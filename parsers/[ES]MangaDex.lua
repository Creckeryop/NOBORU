--[[
MangaDex (https://mangadex.org) through its public API: https://api.mangadex.org
Chapters in Latin American Spanish (es-la) and Spanish (es).

Based on the user's MangaDex.lua, with three changes:
* MangaDex's API and covers reject clients that identify as a browser (verified: HTTP 302 to a
  bot challenge with the app's Chrome user agent, 200 with a plain one), so this catalog
  registers its own user agent for mangadex.org. It also applies to covers and downloads.
* Chapters are listed newest first, like the other catalogs.
* Bad JSON no longer raises an error.

MangaDex asks for attribution to MangaDex and to the scanlation groups, and has rate limits.
MangaDex@Home image URLs are temporary, so they are requested again for every chapter.
]]

local mangaDex = Parser:new("MangaDex", "https://mangadex.org", "ESP", "MANGADEX", 1)

mangaDex.EncodeSearch = true
mangaDex.ImageHeader = "Referer: https://mangadex.org/"

if RegisterHostUserAgent then
	RegisterHostUserAgent("mangadex.org", "Noboru-PSVita (+https://github.com/Creckeryop/NOBORU)")
end

local api = "https://api.mangadex.org"
local pageSize = 20
local chapterPageSize = 100
local maxChapters = 5000

local function request(url)
	local body = FetchCatalogString(url, {Header1 = "Accept: application/json"})
	if type(body) ~= "string" or body == "" then
		Console.error("MangaDex: empty response")
		return nil
	end
	local ok, data = pcall(Json.decode, body)
	if ok and type(data) == "table" and data.result ~= "error" then
		return data
	end
	Console.error("MangaDex: invalid response (" .. #body .. " bytes)")
	return nil
end

local function getTitle(titles)
	if type(titles) ~= "table" then
		return "Título desconocido"
	end
	return titles["es-la"] or titles["es"] or titles["en"] or titles["ja-ro"] or titles["ja"] or next(titles) and titles[next(titles)] or "Título desconocido"
end

local function getCover(item)
	if type(item.relationships) ~= "table" then
		return ""
	end
	for _, relation in ipairs(item.relationships) do
		if relation.type == "cover_art" and type(relation.attributes) == "table" and type(relation.attributes.fileName) == "string" then
			return "https://uploads.mangadex.org/covers/" .. item.id .. "/" .. relation.attributes.fileName .. ".256.jpg"
		end
	end
	return ""
end

local function addManga(items, manga)
	for _, item in ipairs(items or {}) do
		if type(item.id) == "string" and type(item.attributes) == "table" then
			local url = mangaDex.Link .. "/title/" .. item.id
			manga[#manga + 1] = CreateManga(getTitle(item.attributes.title), item.id, getCover(item), mangaDex.ID, url, url)
			coroutine.yield(false)
		end
	end
end

local function listManga(page, manga, search, order)
	local offset = (page - 1) * pageSize
	local url =
		api ..
		"/manga?limit=" ..
			pageSize ..
				"&offset=" ..
					offset ..
						"&includes%5B%5D=cover_art" ..
							"&contentRating%5B%5D=safe&contentRating%5B%5D=suggestive" ..
								"&availableTranslatedLanguage%5B%5D=es-la&availableTranslatedLanguage%5B%5D=es&hasAvailableChapters=true"
	if search and search ~= "" then
		url = url .. "&title=" .. search
	end
	url = url .. "&order%5B" .. (order or "followedCount") .. "%5D=desc"
	local data = request(url)
	if not data or type(data.data) ~= "table" then
		manga.NoPages = true
		return
	end
	addManga(data.data, manga)
	manga.NoPages = offset + #data.data >= (tonumber(data.total) or 0)
end

function mangaDex:getPopularManga(page, manga)
	listManga(page, manga, nil, "followedCount")
end

function mangaDex:getLatestManga(page, manga)
	listManga(page, manga, nil, "latestUploadedChapter")
end

function mangaDex:searchManga(search, page, manga)
	listManga(page, manga, search, "relevance")
end

function mangaDex:getChapters(manga, chapters)
	local offset, seen = 0, {}
	while offset < maxChapters do
		local url =
			api ..
			"/manga/" ..
				manga.Link ..
					"/feed?limit=" ..
						chapterPageSize ..
							"&offset=" ..
								offset ..
									"&translatedLanguage%5B%5D=es-la&translatedLanguage%5B%5D=es" ..
										"&order%5Bvolume%5D=desc&order%5Bchapter%5D=desc" ..
											"&contentRating%5B%5D=safe&contentRating%5B%5D=suggestive&contentRating%5B%5D=erotica"
		local data = request(url)
		if not data or type(data.data) ~= "table" then
			return
		end
		for _, item in ipairs(data.data) do
			local attributes = type(item.attributes) == "table" and item.attributes or {}
			-- Chapters hosted elsewhere (externalUrl) have no pages on MangaDex@Home
			if type(item.id) == "string" and not seen[item.id] and not attributes.externalUrl then
				seen[item.id] = true
				local number, volume, title = attributes.chapter, attributes.volume, attributes.title
				local name
				if type(number) == "string" and number ~= "" then
					name = "Capítulo " .. number
					if type(title) == "string" and title ~= "" then
						name = name .. ": " .. title
					end
				elseif type(title) == "string" and title ~= "" then
					name = title
				else
					name = "Capítulo especial"
				end
				if type(volume) == "string" and volume ~= "" then
					name = "Vol. " .. volume .. " - " .. name
				end
				chapters[#chapters + 1] = {Name = name, Link = item.id, Manga = manga}
				coroutine.yield(false)
			end
		end
		offset = offset + #data.data
		if #data.data == 0 or offset >= (tonumber(data.total) or offset) then
			break
		end
		coroutine.yield(false)
	end
end

function mangaDex:prepareChapter(chapter, pages)
	local data = request(api .. "/at-home/server/" .. chapter.Link)
	if not data or type(data.baseUrl) ~= "string" or type(data.chapter) ~= "table" or type(data.chapter.hash) ~= "string" or type(data.chapter.data) ~= "table" then
		Console.error("MangaDex: chapter image data unavailable")
		return
	end
	-- "data" keeps the original quality uploaded to MangaDex
	for _, filename in ipairs(data.chapter.data) do
		if type(filename) == "string" then
			pages[#pages + 1] = {Link = data.baseUrl .. "/data/" .. data.chapter.hash .. "/" .. filename}
			coroutine.yield(false)
		end
	end
end

function mangaDex:loadChapterPage(page, result)
	result.Link = page.Link
	result.Header1 = self.ImageHeader
end
