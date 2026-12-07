local weeb = Parser:new("Weeb Central", "https://weebcentral.com", "ENG", "WEEBCENTRAL", 1)
weeb.ImageHeader = "Referer: https://weebcentral.com/"

local function clean(value)
	return (value:gsub("<[^>]+>", ""):gsub("&amp;", "&"):gsub("&#39;", "'"):gsub("&quot;", '"'):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function parseList(html, manga)
	local seen = {}
	html = html:gsub('href="https://weebcentral%.com/series/', 'href="/series/')
	for path, block in html:gmatch('<a%s+href="/series/([^"]+)"[^>]*>(.-)</a>') do
		local id = path:match("^([%w]+)")
		local cover = block:match('<img[^>]-src="(https://[^"]+%.jpg)"')
		local name = block:match('<img[^>]-alt="([^"]+) cover"')
		if id and cover and name and not seen[id] then
			seen[id] = true
			local url = weeb.Link .. "/series/" .. path
			manga[#manga + 1] = CreateManga(clean(name), path, cover, weeb.ID, url, url)
			coroutine.yield(false)
		end
	end
end

function weeb:getLatestManga(page, manga)
	manga.NoPages = true
	if page == 1 then parseList(FetchCatalogString(self.Link), manga) end
end

weeb.EncodeSearch = true

function weeb:searchManga(query, page, manga)
	local offset = (page - 1) * 32
	local html = FetchCatalogString(self.Link .. "/search/data?text=" .. query .. "&limit=32&offset=" .. offset)
	parseList(html, manga)
	manga.NoPages = not html:match("<button[^>]-hx%-get=")
end

function weeb:getChapters(manga, chapters)
	local id = manga.Link:match("^([%w]+)")
	if not id then return end
	local html = FetchCatalogString(self.Link .. "/series/" .. id .. "/full-chapter-list")
	if not html:find('/chapters/', 1, true) then
		html = FetchCatalogString(self.Link .. "/series/" .. manga.Link)
	end
	local seen = {}
	for chapterId, block in html:gmatch('<a%s+href="/chapters/([%w]+)"[^>]*>(.-)</a>') do
		local name = block:match('<span class="">(.-)</span>')
		if name and not seen[chapterId] then
			seen[chapterId] = true
			chapters[#chapters + 1] = {Name = clean(name), Link = chapterId, Manga = manga}
			coroutine.yield(false)
		end
	end
end

function weeb:prepareChapter(chapter, pages)
	local html = FetchCatalogString(self.Link .. "/chapters/" .. chapter.Link .. "/images?is_prev=False&current_page=1&reading_style=long_strip")
	for url in html:gmatch('<img%s+src="(https://[^"]+)"') do
		local path = url:match("^[^?]+"):lower()
		if not (path:match("%.png$") or path:match("%.jpe?g$") or path:match("%.webp$")) then
			for i = #pages, 1, -1 do pages[i] = nil end
			Console.error("Weeb Central: unsupported image format")
			return
		end
		pages[#pages + 1] = {Link = url}
		coroutine.yield(false)
	end
end

function weeb:loadChapterPage(page, result)
	result.Link = page.Link
	result.Header1 = self.ImageHeader
end
