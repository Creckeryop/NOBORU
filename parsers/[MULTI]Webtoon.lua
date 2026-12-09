local function buildWebtoon(lang, code, name)
	local parser = Parser:new(name, "https://www.webtoons.com", code, "WEBTOON_" .. code, 1)
	parser.EncodeSearch = true
	parser.ImageHeader = "Referer: https://www.webtoons.com/"
	local rankings = {"popular", "trending", "originals", "canvas"}
	local function fetch(url)
		return FetchCatalogString(url, {Header1 = parser.ImageHeader, Cookie = "ageGatePass=true; locale=" .. lang .. "; needGDPR=false"})
	end
	local function list(url, manga)
		local html = fetch(url)
		for path, block in html:gmatch('<a%s+href="https://www%.webtoons%.com/([^"]-title_no=%d+)"[^>]*>(.-)</a>') do
			local name = block:match('<strong class="title">(.-)</strong>')
			local cover = block:match('<img[^>]-src="(https://[^"]+)"')
			local adult = block:match('data%-title%-unsuitable%-for%-children="true"')
			if name and cover and (Settings.NSFW or not adult) then
				local url = parser.Link .. "/" .. path:gsub("&amp;", "&")
				name = name:gsub("<[^>]+>", ""):gsub("&amp;", "&"):gsub("&#39;", "'"):gsub("&quot;", '"')
				manga[#manga + 1] = CreateManga(name, path:gsub("&amp;", "&"), cover:gsub("&amp;", "&"), parser.ID, url, url)
				coroutine.yield(false)
			end
		end
		return html
	end
	function parser:getPopularManga(page, manga)
		local ranking = rankings[page]
		manga.NoPages = page >= #rankings
		if ranking then list(self.Link .. "/" .. lang .. "/ranking/" .. ranking, manga) end
	end
	function parser:searchManga(query, page, manga)
		local html = list(self.Link .. "/" .. lang .. "/search?keyword=" .. query .. "&page=" .. page, manga)
		manga.NoPages = not html:match('[?&;]page=' .. (page + 1) .. '[^%d]')
	end
	function parser:getChapters(manga, chapters)
		local id = manga.Link:match("title_no=(%d+)")
		if not id then return end
		local kind = manga.Link:find("/canvas/", 1, true) and "canvas" or "webtoon"
		local url = "https://m.webtoons.com/api/v1/" .. kind .. "/" .. id .. "/episodes?pageSize=99999"
		if kind == "canvas" then url = url .. "&readingLanguageCode=" .. lang end
		local data = Json.decode(fetch(url))
		local entries = type(data) == "table" and data.result and data.result.episodeList or {}
		for i = #entries, 1, -1 do
			local entry = entries[i]
			if type(entry.viewerLink) == "string" and entry.viewerLink:match("^/") then
				chapters[#chapters + 1] = {Name = entry.episodeTitle or tostring(entry.episodeNo), Link = entry.viewerLink, Manga = manga}
			end
		end
	end
	function parser:prepareChapter(chapter, pages)
		local html = fetch(self.Link .. chapter.Link)
		for url in html:gmatch('<img[^>]-class="_images"[^>]-data%-url="(https://[^"]+)"') do
			pages[#pages + 1] = {Link = url:gsub("&amp;", "&")}
			coroutine.yield(false)
		end
	end
	function parser:loadChapterPage(page, result)
		result.Link = page.Link
		result.Header1 = self.ImageHeader
	end
end

buildWebtoon("en", "ENG", "WEBTOON")
buildWebtoon("es", "ESP", "WEBTOON Español")
buildWebtoon("fr", "FRA", "WEBTOON Français")
buildWebtoon("de", "DEU", "WEBTOON Deutsch")
