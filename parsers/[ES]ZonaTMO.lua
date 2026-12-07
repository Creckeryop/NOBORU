local zona = Parser:new("ZonaTMO", "https://zonatmo.to", "ESP", "ZONATMO", 1)
zona.EncodeSearch = true
zona.ImageHeader = "Referer: https://zonatmo.to/"
local api = zona.Link .. "/wp-api/api"

local function getData(url)
	local body = FetchCatalogString(url)
	local value = Json.decode(body)
	if type(value) == "table" and type(value.data) == "table" then return value.data end
	Console.error("ZonaTMO: invalid response (" .. #body .. " bytes)")
end

local function list(page, manga, query)
	local url = api .. "/listing/manga?page=" .. page .. "&orderBy=post_modified"
	if query and query ~= "" then url = url .. "&search=" .. query end
	local data = getData(url)
	manga.NoPages = true
	if not data then return end
	for _, item in ipairs(data.items or {}) do
		if type(item.slug) == "string" and type(item.title) == "string" then
			local cover = type(item.cover) == "string" and item.cover or ""
			if cover ~= "" and not cover:match("^https?://") then
				cover = zona.Link .. "/wp-content/uploads/" .. cover:gsub("^/+", "")
			end
			local url = zona.Link .. "/manga/" .. item.slug
			manga[#manga + 1] = CreateManga(item.title, item.slug, cover, zona.ID, url, url)
			coroutine.yield(false)
		end
	end
	manga.NoPages = not (type(data.pagination) == "table" and data.pagination.has_next == true)
end

function zona:getLatestManga(page, manga)
	list(page, manga)
end

function zona:searchManga(query, page, manga)
	list(page, manga, query)
end

function zona:getChapters(manga, chapters)
	local result, seen, page = {}, {}, 1
	while page <= 60 do
		local data = getData(api .. "/single/manga/" .. manga.Link .. "/chapters?page=" .. page .. "&postsPerPage=50&order=asc")
		if not data then return end
		local items = data.items or {}
		for _, item in ipairs(items) do
			if item.id and type(item.slug) == "string" and not seen[item.id] then
				seen[item.id] = true
				result[#result + 1] = {Name = item.title or ("Capítulo " .. tostring(item.chapter_number or "?")), Link = manga.Link .. "/" .. item.slug, Manga = manga, number = tonumber(item.chapter_number) or 0}
			end
		end
		local total = type(data.pagination) == "table" and tonumber(data.pagination.total_pages) or page
		if #items == 0 or page >= (total or page) then break end
		page = page + 1
		coroutine.yield(false)
	end
	table.sort(result, function(a, b) return a.number > b.number end)
	for _, chapter in ipairs(result) do
		chapter.number = nil
		chapters[#chapters + 1] = chapter
	end
end

function zona:prepareChapter(chapter, pages)
	local data = getData(api .. "/single/manga/" .. chapter.Link)
	local info = data and data.chapter
	if type(info) ~= "table" or type(info.jit) ~= "string" then return end
	local images = info.images or {}
	table.sort(images, function(a, b) return (tonumber(a.page_number) or 0) < (tonumber(b.page_number) or 0) end)
	for _, image in ipairs(images) do
		if type(image.image_url) == "string" then
			pages[#pages + 1] = {Link = "https://cdn.zonatmo.to/manga/" .. info.jit .. "/" .. image.image_url}
		end
	end
end

function zona:loadChapterPage(page, result)
	result.Link = page.Link
	result.Header1 = self.ImageHeader
end
