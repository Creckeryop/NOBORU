-- Tumanga (Next.js) server-renders its manga cards and chapter lists in plain HTML.
-- It does not host pages: every chapter links to mangadex.org/chapter/<uuid>, so pages
-- are fetched from the MangaDex at-home API, which rejects browser user agents.
local tumanga = Parser:new("Tumanga", "https://tumanga.es", "ESP", "TUMANGA", 1)
tumanga.EncodeSearch = true

RegisterHostUserAgent("mangadex.org", "Noboru-PSVita (+https://github.com/Creckeryop/NOBORU)")

local function clean(text)
	text = text:gsub("<!%-%-.-%-%->", ""):gsub("<[^>]+>", "")
	text = text:gsub("&amp;", "&"):gsub("&quot;", '"'):gsub("&#x27;", "'"):gsub("&#39;", "'"):gsub("&lt;", "<"):gsub("&gt;", ">")
	return (text:gsub("^%s+", ""):gsub("%s+$", ""))
end

local function addCards(html, manga)
	local seen = {}
	for slug, body in html:gmatch('<a class="ed%-card" href="/manga/([^"/?#]+)">(.-)</a>') do
		local title = body:match('<div class="ed%-card%-title">(.-)</div>')
		local cover = body:match('<img[^>]-src="([^"]+)"') or ""
		if title and not seen[slug] then
			seen[slug] = true
			local url = tumanga.Link .. "/manga/" .. slug
			manga[#manga + 1] = CreateManga(clean(title), slug, cover, tumanga.ID, url, url)
			coroutine.yield(false)
		end
	end
end

function tumanga:getPopularManga(page, manga)
	manga.NoPages = true
	if page == 1 then
		addCards(FetchCatalogString(self.Link .. "/catalog"), manga)
	end
end

function tumanga:getLatestManga(page, manga)
	manga.NoPages = true
	if page == 1 then
		local html = FetchCatalogString(self.Link .. "/")
		local section = html:match("<h2>Nuevas en el catálogo</h2>(.-)<h2>") or html
		addCards(section, manga)
	end
end

function tumanga:searchManga(search, page, manga)
	manga.NoPages = true
	if page == 1 then
		addCards(FetchCatalogString(self.Link .. "/catalog?q=" .. search), manga)
	end
end

function tumanga:getChapters(manga, chapters)
	local html = FetchCatalogString(self.Link .. "/manga/" .. manga.Link)
	local list = html:match('<div class="ed%-chapter%-list">(.-)</section>') or html
	local seen = {}
	-- The list is rendered newest first ("N → 1").
	for id, body in list:gmatch('<a href="https://mangadex%.org/chapter/([%x%-]+)"[^>]-class="ed%-chapter%-row">(.-)</a>') do
		if not seen[id] then
			seen[id] = true
			local number = clean(body:match('<span class="ed%-chapter%-num">(.-)</span>') or "")
			local name = clean(body:match('<span class="ed%-chapter%-name">(.-)</span>') or "")
			local label = "Capítulo " .. number
			if name ~= "" then label = label .. ": " .. name end
			chapters[#chapters + 1] = {Name = label, Link = id, Manga = manga}
			coroutine.yield(false)
		end
	end
end

function tumanga:prepareChapter(chapter, pages)
	local response = FetchCatalogString("https://api.mangadex.org/at-home/server/" .. chapter.Link)
	local ok, payload = pcall(Json.decode, response)
	if not ok or type(payload) ~= "table" or type(payload.baseUrl) ~= "string" or type(payload.chapter) ~= "table" or type(payload.chapter.data) ~= "table" then
		Console.error("Tumanga: invalid MangaDex at-home response (" .. #response .. " bytes)")
		return
	end
	local base = payload.baseUrl .. "/data/" .. payload.chapter.hash .. "/"
	for _, file in ipairs(payload.chapter.data) do
		pages[#pages + 1] = {Link = base .. file}
		coroutine.yield(false)
	end
end

function tumanga:loadChapterPage(page, result)
	result.Link = page.Link
end
