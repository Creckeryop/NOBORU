local fox = Parser:new("HentaiFox", "https://hentaifox.com", "ENG", "HENTAIFOX", 1)
fox.NSFW = true
fox.ImageHeader = "Referer: https://hentaifox.com/"
fox.EncodeSearch = true

local function list(path, page, manga)
	local html = FetchCatalogString(fox.Link .. path, {Header1 = fox.ImageHeader})
	local seen = {}
	for block in html:gmatch('<div class="inner_thumb">(.-)</h2>') do
		local id = block:match('href="/gallery/(%d+)/"')
		local cover = block:match('data%-src="(https://[^"]+)"')
		local name = block:match('<h2 class="g_title"><a[^>]*>(.-)</a>')
		if id and cover and name and not seen[id] then
			seen[id] = true
			name = name:gsub("<[^>]+>", ""):gsub("&amp;", "&"):gsub("&#39;", "'"):gsub("&quot;", '"')
			local url = fox.Link .. "/gallery/" .. id .. "/"
			manga[#manga + 1] = CreateManga(name, id, cover, fox.ID, url, url)
			coroutine.yield(false)
		end
	end
	manga.NoPages = #manga == 0 or not html:match('href="[^"]-pag/' .. (page + 1) .. '/')
end

function fox:getPopularManga(page, manga)
	list("/language/english/popular/pag/" .. page .. "/", page, manga)
end

function fox:getLatestManga(page, manga)
	list("/language/english/pag/" .. page .. "/", page, manga)
end

function fox:getChapters(manga, chapters)
	chapters[1] = {Name = manga.Name, Link = manga.Link, Manga = manga}
end

function fox:prepareChapter(chapter, pages)
	local html = FetchCatalogString(self.Link .. "/gallery/" .. chapter.Link .. "/", {Header1 = self.ImageHeader})
	local total = tonumber(html:match('id="load_pages"%s+value="(%d+)"')) or 0
	for i = 1, math.min(total, 2000) do
		pages[i] = {Link = self.Link .. "/g/" .. chapter.Link .. "/" .. i .. "/"}
	end
end

function fox:loadChapterPage(page, result)
	local html = FetchCatalogString(page.Link, {Header1 = self.ImageHeader})
	result.Link = html:match('<img%s+id="gimg"[^>]-data%-src="(https://[^"]+)"')
	result.Header1 = self.ImageHeader
end
