local toon = Parser:new("ToonBR", "https://beta.toonbr.com", "BRA", "TOONBR", 1)
toon.EncodeSearch = true
toon.ImageHeader = "Referer: https://beta.toonbr.com/"
local api = "https://api.toonbr.com/api"
local cdn = "https://cdn2.toonbr.com"

local function request(url)
	local body = FetchCatalogString(url, {Header1 = toon.ImageHeader})
	local data = Json.decode(body)
	if type(data) == "table" then return data end
	Console.error("ToonBR: invalid response (" .. #body .. " bytes)")
end

local function addList(items, manga)
	for _, item in ipairs(items or {}) do
		if type(item.slug) == "string" and type(item.title) == "string" then
			local cover = type(item.coverImage) == "string" and cdn .. item.coverImage or ""
			local url = toon.Link .. "/manga/" .. item.slug
			manga[#manga + 1] = CreateManga(item.title, item.slug, cover, toon.ID, url, url)
			coroutine.yield(false)
		end
	end
end

function toon:getPopularManga(page, manga)
	manga.NoPages = true
	if page == 1 then addList(request(api .. "/manga/popular?limit=60"), manga) end
end

function toon:getLatestManga(page, manga)
	manga.NoPages = true
	if page == 1 then addList(request(api .. "/manga/latest?limit=60"), manga) end
end

function toon:searchManga(query, page, manga)
	local data = request(api .. "/manga?page=" .. page .. "&limit=60&search=" .. query)
	local items = data and data.data or {}
	addList(items, manga)
	manga.NoPages = #items < 60
end

function toon:getChapters(manga, chapters)
	local data = request(api .. "/manga/" .. manga.Link)
	if not data then return end
	local items = {}
	for _, item in ipairs(data.chapters or {}) do
		if type(item.id) == "string" then
			items[#items + 1] = {Name = item.title or ("Capítulo " .. tostring(item.chapterNumber or "?")), Link = item.id, Manga = manga, number = tonumber(item.chapterNumber) or 0}
		end
	end
	table.sort(items, function(a,b) return a.number > b.number end)
	for _, item in ipairs(items) do item.number = nil; chapters[#chapters + 1] = item end
end

function toon:prepareChapter(chapter, pages)
	local data = request(api .. "/chapter/" .. chapter.Link)
	for _, page in ipairs(data and data.pages or {}) do
		if type(page.imageUrl) == "string" then pages[#pages + 1] = {Link = cdn .. page.imageUrl} end
	end
end

function toon:loadChapterPage(page, result)
	result.Link = page.Link
	result.Header1 = self.ImageHeader
end
