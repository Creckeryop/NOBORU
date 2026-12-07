local olympus = Parser:new("Olympus Biblioteca", "https://olympusbiblioteca.com", "ESP", "OLYMPUSBIBLIOTECA", 1)
olympus.ImageHeader = "Referer: https://olympusbiblioteca.com/"

local function request(path)
	local body = FetchCatalogString(olympus.Link .. path)
	local data = Json.decode(body)
	if type(data) == "table" then return data end
	Console.error("Olympus: invalid response (" .. #body .. " bytes)")
end

local function list(path, page, manga)
	local data = request(path .. page)
	manga.NoPages = true
	if not data then return end
	for _, item in ipairs(data.data or {}) do
		if type(item.slug) == "string" and type(item.name) == "string" then
			local url = olympus.Link .. "/series/comic-" .. item.slug
			manga[#manga + 1] = CreateManga(item.name, item.slug, type(item.cover) == "string" and item.cover or "", olympus.ID, url, url)
			coroutine.yield(false)
		end
	end
	manga.NoPages = page >= (tonumber(data.last_page) or page)
end

function olympus:getPopularManga(page, manga)
	list("/api/rankings?period=total_ranking&page=", page, manga)
end

function olympus:getLatestManga(page, manga)
	list("/api/new-chapters?page=", page, manga)
end

olympus.EncodeSearch = true

function olympus:searchManga(query, page, manga)
	local data = request("/api/series/list")
	manga.NoPages = true
	if not data then return end
	local term = query:gsub("%%(%x%x)", function(hex) return string.char(tonumber(hex, 16)) end):lower()
	local first, matched = (page - 1) * 20, 0
	for _, item in ipairs(data.data or {}) do
		if type(item.slug) == "string" and type(item.name) == "string" and
			(item.type == nil or item.type == "comic") and item.name:lower():find(term, 1, true) then
			matched = matched + 1
			if matched > first and matched <= first + 20 then
				local url = self.Link .. "/series/comic-" .. item.slug
				manga[#manga + 1] = CreateManga(item.name, item.slug, type(item.cover) == "string" and item.cover or "", self.ID, url, url)
			end
			if matched > first + 20 then manga.NoPages = false; break end
		end
	end
end

function olympus:getChapters(manga, chapters)
	local page = 1
	while page <= 60 do
		local data = request("/api/series/" .. manga.Link .. "/chapters?direction=desc&type=comic&page=" .. page)
		if not data then return end
		local items = data.data or {}
		for _, item in ipairs(items) do
			if item.id and item.name then
				chapters[#chapters + 1] = {Name = "Capítulo " .. tostring(item.name), Link = tostring(item.id) .. "/comic-" .. manga.Link, Manga = manga}
			end
		end
		local total = type(data.meta) == "table" and tonumber(data.meta.last_page) or page
		if #items == 0 or page >= (total or page) then return end
		page = page + 1
		coroutine.yield(false)
	end
end

function olympus:prepareChapter(chapter, pages)
	local html = FetchCatalogString(self.Link .. "/capitulo/" .. chapter.Link)
	for url in html:gmatch('<div class="panel"[^>]*><img%s+src="(https://[^"]+)"') do
		pages[#pages + 1] = {Link = url}
		coroutine.yield(false)
	end
end

function olympus:loadChapterPage(page, result)
	result.Link = page.Link
	result.Header1 = self.ImageHeader
end
