local mangaPill = Parser:new("MangaPill", "https://mangapill.com", "ENG", "MANGAPILL", 2)
mangaPill.EncodeSearch = true
mangaPill.ImageHeader = "Referer: https://mangapill.com/"

mangaPill.Filters = {
	{Name = "Type", Type = "radio", Tags = {"All", "Manga", "Novel", "One-Shot", "Doujinshi", "Manhua", "OEL"}},
	{Name = "Status", Type = "radio", Tags = {"All", "Publishing", "Finished", "On Hiatus", "Discontinued", "Not Yet Published"}},
	{Name = "Genre", Type = "check", Tags = {
		"Action", "Adventure", "Comedy", "Demons", "Drama", "Ecchi", "Fantasy",
		"Game", "Harem", "Historical", "Horror", "Isekai", "Josei", "Magic", "Martial Arts",
		"Mecha", "Military", "Mystery", "Parody", "Psychological", "Romance", "School",
		"Sci-Fi", "Seinen", "Shoujo", "Shounen", "Slice of Life", "Sports", "Super Power",
		"Supernatural", "Thriller", "Tragedy", "Vampire"
	}}
}

local entities = {amp = "&", lt = "<", gt = ">", quot = '"', apos = "'", nbsp = " "}
local function plainText(html)
	return (html:gsub("<[^>]*>", ""):gsub("^%s+", ""):gsub("%s+$", ""):gsub("&([#%w]+);", function(entity)
		local hex = entity:match("^#[xX](%x+)$")
		local decimal = entity:match("^#(%d+)$")
		local code = hex and tonumber(hex, 16) or tonumber(decimal)
		if code and code <= 0x10FFFF and (code < 0xD800 or code > 0xDFFF) then
			return u8c(code)
		end
		return entities[entity]
	end))
end

local function listManga(page, manga, search, filter)
	local url = mangaPill.Link .. "/search?q=" .. search .. "&page=" .. page
	filter = filter or {}
	if filter.Type and filter.Type ~= "All" then
		url = url .. "&type=" .. EncodeCatalogQuery(filter.Type:lower())
	end
	if filter.Status and filter.Status ~= "All" then
		url = url .. "&status=" .. EncodeCatalogQuery(filter.Status:lower())
	end
	for _, genre in ipairs(filter.Genre or {}) do
		url = url .. "&genre=" .. EncodeCatalogQuery(genre)
	end
	local html = FetchCatalogString(url)
	local entries = {}
	for path, contents in html:gmatch('<a%s+href="/manga/([^"]+)"[^>]*>(.-)</a>') do
		local entry = entries[path] or {}
		entries[path] = entry
		local cover = contents:match('data%-src="(https://[^"?]+)')
		if cover and not cover:lower():match("%.webp$") then entry.cover = cover end
		local title = contents:match('class="[^"]*line%-clamp%-2[^"]*"[^>]*>(.-)</div>')
		if title and not entry.added then
			local name = plainText(title)
			if name ~= "" then
				manga[#manga + 1] = CreateManga(name, path, entry.cover or "", mangaPill.ID, mangaPill.Link .. "/manga/" .. path, mangaPill.Link .. "/manga/" .. path)
				entry.added = true
				coroutine.yield(false)
			end
		end
	end
	manga.NoPages = not html:match('[?&;]page=' .. (page + 1) .. '[^%d]')
end

local function listHome(page, manga, featured)
	manga.NoPages = true
	if page ~= 1 then return end
	local html = FetchCatalogString(mangaPill.Link)
	local boundary = html:find("New Chapters", 1, true)
	if not boundary then return end
	html = featured and html or html:sub(boundary)
	local covers, seen = {}, {}
	for id, contents in html:gmatch('<a%s+href="/chapters/(%d+)%-[^"]+"[^>]*>(.-)</a>') do
		local cover = contents:match('data%-src="(https://[^"?]+)')
		if cover and not cover:lower():match("%.webp$") then covers[id] = cover end
	end
	for id, slug, name in html:gmatch('<a%s+href="/manga/(%d+)/([^"]+)"[^>]*>%s*<div[^>]*>([^<]+)') do
		if not seen[id] then
			seen[id] = true
			local path = id .. "/" .. slug
			local url = mangaPill.Link .. "/manga/" .. path
			manga[#manga + 1] = CreateManga(plainText(name), path, covers[id] or "", mangaPill.ID, url, url)
			coroutine.yield(false)
		end
	end
end

function mangaPill:getPopularManga(page, manga)
	listHome(page, manga, true)
end

mangaPill.Letters = {}
for letter = string.byte("A"), string.byte("Z") do
	mangaPill.Letters[#mangaPill.Letters + 1] = string.char(letter)
end

function mangaPill:getLetterManga(page, manga, letter)
	listManga(page, manga, EncodeCatalogQuery(letter))
end

function mangaPill:getLatestManga(page, manga)
	listHome(page, manga, false)
end

function mangaPill:searchManga(search, page, manga, filter)
	listManga(page, manga, search, filter)
end

function mangaPill:getChapters(manga, chapters)
	local html = FetchCatalogString(self.Link .. "/manga/" .. manga.Link)
	local seen = {}
	for path, label in html:gmatch('<a%s+[^>]-href="/chapters/([^"]+)"[^>]*>(.-)</a>') do
		local name = plainText(label)
		if name ~= "" and not seen[path] then
			seen[path] = true
			chapters[#chapters + 1] = {Name = name, Link = path, Manga = manga}
			coroutine.yield(false)
		end
	end
end

function mangaPill:prepareChapter(chapter, pages)
	local html = FetchCatalogString(self.Link .. "/chapters/" .. chapter.Link)
	for image in html:gmatch('<img[^>]-class="js%-page"[^>]-data%-src="(https://[^"]+)"') do
		local path = image:match("^[^?]+"):lower()
		if path:match("%.jpe?g$") or path:match("%.png$") then
			pages[#pages + 1] = {Link = image}
		else
			for i = #pages, 1, -1 do pages[i] = nil end
			Console.error("MangaPill: unsupported image format")
			return
		end
		coroutine.yield(false)
	end
end

function mangaPill:loadChapterPage(page, result)
	result.Link = page.Link
	result.Header1 = self.ImageHeader
end
