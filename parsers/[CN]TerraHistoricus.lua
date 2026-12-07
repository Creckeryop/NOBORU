local terra = Parser:new("Terra Historicus", "https://comic.hypergryph.com", "CHN", "TERRAHISTORICUS", 1)
terra.ImageHeader = "Referer: https://comic.hypergryph.com/"
local topics = {"terra-historicus", "talos-ii-historicus"}

local function api(path)
	local body = FetchCatalogString(terra.Link .. path, {Header1 = terra.ImageHeader})
	local result = Json.decode(body)
	if type(result) == "table" and result.code == 0 then return result.data end
	Console.error("Terra Historicus: invalid response (" .. #body .. " bytes)")
end

local function list(page, manga, endpoint)
	manga.NoPages = page >= #topics
	local topic = topics[page]
	if not topic then return end
	for _, item in ipairs(api(endpoint .. topic) or {}) do
		if type(item.cid) == "string" and type(item.title) == "string" then
			local url = terra.Link .. "/api/comic/" .. item.cid
			manga[#manga + 1] = CreateManga(item.title, item.cid, type(item.cover) == "string" and item.cover or "", terra.ID, url, url)
			coroutine.yield(false)
		end
	end
end

function terra:getPopularManga(page, manga)
	list(page, manga, "/api/comic?topicKey=")
end

function terra:getLatestManga(page, manga)
	list(page, manga, "/api/recentUpdate?topicKey=")
end

function terra:getChapters(manga, chapters)
	local data = api("/api/comic/" .. manga.Link)
	for _, episode in ipairs(data and data.episodes or {}) do
		if type(episode.cid) == "string" then
			chapters[#chapters + 1] = {Name = (episode.shortTitle or "") .. " " .. (episode.title or episode.cid), Link = manga.Link .. "/episode/" .. episode.cid, Manga = manga}
		end
	end
end

function terra:prepareChapter(chapter, pages)
	local data = api("/api/comic/" .. chapter.Link)
	for i = 1, #(data and data.pageInfos or {}) do
		pages[i] = {Link = "/api/comic/" .. chapter.Link .. "/page?pageNum=" .. i}
	end
end

function terra:loadChapterPage(page, result)
	local data = api(page.Link)
	result.Link = type(data) == "table" and data.url or nil
	result.Header1 = self.ImageHeader
end
