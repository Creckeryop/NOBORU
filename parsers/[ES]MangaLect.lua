local mangaLect = Parser:new("MangaLect", "https://mangalect.org", "ESP", "MANGALECT", 1)
mangaLect.EncodeSearch = true
mangaLect.ImageHeader = "Referer: https://mangalect.org/"

local function list(page, manga, query)
	local url = mangaLect.Link .. "/api/buscar_mangas/?page=" .. page .. "&page_size=20"
	if query and query ~= "" then url = url .. "&query=" .. query end
	local response = FetchCatalogString(url)
	local payload = Json.decode(response)
	manga.NoPages = true
	if type(payload) ~= "table" or type(payload.resultados) ~= "table" then
		Console.error("MangaLect: invalid response (" .. #response .. " bytes)")
		return
	end
	for _, item in ipairs(payload.resultados) do
		if type(item.slug) == "string" and type(item.titulo) == "string" then
			local cover = type(item.portada) == "string" and ("https://images.mangalect.org/file/leermangaesp/" .. item.portada) or ""
			local url = mangaLect.Link .. "/info/" .. item.slug .. "/"
			manga[#manga + 1] = CreateManga(item.titulo, item.slug, cover, mangaLect.ID, url, url)
			coroutine.yield(false)
		end
	end
	manga.NoPages = page >= (tonumber(payload.total_pages) or page)
end

function mangaLect:getPopularManga(page, manga)
	list(page, manga)
end

function mangaLect:searchManga(search, page, manga)
	list(page, manga, search)
end

function mangaLect:getChapters(manga, chapters)
	local html = FetchCatalogString(self.Link .. "/info/" .. manga.Link .. "/")
	local seen = {}
	for path, attrs, contents in html:gmatch('<a%s+href="/lectura/([^"]+)"([^>]*)>(.-)</a>') do
		local number = attrs:match('data%-chapter="([^"]+)"')
		if number and not seen[path] then
			seen[path] = true
			chapters[#chapters + 1] = {Name = "Capítulo " .. number, Link = path, Manga = manga}
			coroutine.yield(false)
		end
	end
end

function mangaLect:prepareChapter(chapter, pages)
	local html = FetchCatalogString(self.Link .. "/lectura/" .. chapter.Link)
	local seen = {}
	for url in html:gmatch('<img%s+src="(https://images%.mangalect%.org/[^"]+)"%s+class="manga%-image"') do
		if url and not seen[url] then
			seen[url] = true
			pages[#pages + 1] = {Link = url}
			coroutine.yield(false)
		end
	end
end

function mangaLect:loadChapterPage(page, result)
	result.Link = page.Link
	result.Header1 = self.ImageHeader
end
