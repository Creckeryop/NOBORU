local api = "https://api.mangadex.org"
local limit = 20
local ratings = "&contentRating%5B%5D=safe&contentRating%5B%5D=suggestive"

local mangaDex = Parser:new("MangaDex", "https://mangadex.org", "DIF", "MANGADEX3", 4)
mangaDex.EncodeSearch = true
mangaDex.Languages = {
	ENG = {"en"}, ESP = {"es", "es-la"}, FRA = {"fr"}, PRT = {"pt"}, BRA = {"pt-br"},
	JAP = {"ja"}, DEU = {"de"}, ITA = {"it"}, RUS = {"ru"}, TUR = {"tr"}, VIE = {"vi"},
	POL = {"pl"}, IDN = {"id"}, CHN = {"zh", "zh-hk"}, ROU = {"ro"}, KOR = {"ko"}
}

mangaDex.Filters = {
    {
        Name = "Sort By",
        Type = "radio",
        Tags = {
            "Best Match", "Latest Upload", "Oldest Upload",
            "Title Ascending", "Title Descending",
            "Recently Added", "Oldest Added",
            "Most Follows", "Fewest Follows",
            "Year Ascending", "Year Descending"
        }
    },
    {
        Name = "Original Language",
        Type = "radio",
        Tags = {
            "All languages", "Japanese", "Korean",
            "Chinese (Simplified)", "Chinese (Traditional)",
            "English", "Spanish", "Spanish (LATAM)",
            "French", "German", "Italian",
            "Portuguese", "Portuguese (Br)", "Russian",
            "Polish", "Arabic", "Thai",
            "Vietnamese", "Indonesian", "Filipino"
        }
    },
    {
        Name = "Demographic",
        Type = "check",
        Tags = {"Shounen", "Shoujo", "Seinen", "Josei", "None"}
    },
    {
        Name = "Content Rating",
        Type = "check",
        Tags = {"Safe", "Suggestive", "Erotica"},
        Default = {"Safe", "Suggestive"}
    },
    {
        Name = "Publication Status",
        Type = "check",
        Tags = {"Ongoing", "Completed", "Hiatus", "Cancelled"}
    },
    {
        Name = "Genre",
        Type = "checkcross",
        Tags = {
            "Action", "Adventure", "Comedy", "Crime", "Drama",
            "Fantasy", "Historical", "Horror", "Isekai",
            "Magical Girls", "Mecha", "Medical", "Mystery",
            "Philosophical", "Psychological", "Romance",
            "Sci-Fi", "Slice of Life", "Sports", "Superhero",
            "Thriller", "Tragedy", "Wuxia",
            "Boys' Love", "Girls' Love"
        }
    },
    {
        Name = "Theme",
        Type = "checkcross",
        Tags = {
            "Aliens", "Animals", "Cooking", "Crossdressing",
            "Delinquents", "Demons", "Genderswap", "Ghosts",
            "Gyaru", "Harem", "Loli", "Mafia", "Magic",
            "Martial Arts", "Military", "Monster Girls",
            "Monsters", "Music", "Ninja", "Office Workers",
            "Police", "Post-Apocalyptic", "Reincarnation",
            "Reverse Harem", "Samurai", "School Life", "Shota",
            "Supernatural", "Survival", "Time Travel",
            "Traditional Games", "Vampires", "Video Games",
            "Virtual Reality", "Zombies"
        }
    }
}

local OrderKeys = {
    ["Best Match"] = "&order%5Brelevance%5D=desc",
    ["Latest Upload"] = "&order%5BlatestUploadedChapter%5D=desc",
    ["Oldest Upload"] = "&order%5BlatestUploadedChapter%5D=asc",
    ["Title Ascending"] = "&order%5Btitle%5D=asc",
    ["Title Descending"] = "&order%5Btitle%5D=desc",
    ["Recently Added"] = "&order%5BcreatedAt%5D=desc",
    ["Oldest Added"] = "&order%5BcreatedAt%5D=asc",
    ["Most Follows"] = "&order%5BfollowedCount%5D=desc",
    ["Fewest Follows"] = "&order%5BfollowedCount%5D=asc",
    ["Year Ascending"] = "&order%5Byear%5D=asc",
    ["Year Descending"] = "&order%5Byear%5D=desc"
}

local LangCodes = {
    ["All languages"] = "",
    ["Japanese"] = "ja", ["Korean"] = "ko",
    ["Chinese (Simplified)"] = "zh", ["Chinese (Traditional)"] = "zh-hk",
    ["English"] = "en", ["Spanish"] = "es", ["Spanish (LATAM)"] = "es-la",
    ["French"] = "fr", ["German"] = "de", ["Italian"] = "it",
    ["Portuguese"] = "pt", ["Portuguese (Br)"] = "pt-br", ["Russian"] = "ru",
    ["Polish"] = "pl", ["Arabic"] = "ar", ["Thai"] = "th",
    ["Vietnamese"] = "vi", ["Indonesian"] = "id", ["Filipino"] = "tl"
}

local DemographicKeys = {
    ["Shounen"] = "shounen", ["Shoujo"] = "shoujo",
    ["Seinen"] = "seinen", ["Josei"] = "josei", ["None"] = "none"
}

local StatusKeys = {
    ["Ongoing"] = "ongoing", ["Completed"] = "completed",
    ["Hiatus"] = "hiatus", ["Cancelled"] = "cancelled"
}

local ContentRatingKeys = {
    ["Safe"] = "safe", ["Suggestive"] = "suggestive",
    ["Erotica"] = "erotica", ["Pornographic"] = "pornographic"
}

local function languageParams(key)
	local params = {}
	for _, code in ipairs(mangaDex.Languages[Settings.ParserLanguage] or {}) do
		params[#params + 1] = "&" .. key .. "%5B%5D=" .. code
	end
	return table.concat(params)
end

local function request(path)
	local response = FetchCatalogString(api .. path)
	local data = Json.decode(response)
	if type(data) == "table" and data.result == "ok" then
		return data
	end
	Console.error("MangaDex: invalid response (" .. #response .. " bytes): " .. response:sub(1, 160))
end

local tagIds

local function addChoices(params, key, choices, values)
	for _, choice in ipairs(choices or {}) do
		local value = values[choice]
		if value then params[#params + 1] = "&" .. key .. "%5B%5D=" .. value end
	end
end

local function searchParams(filter)
	filter = filter or {}
	local params = {OrderKeys[filter["Sort By"]] or OrderKeys["Best Match"]}
	addChoices(params, "contentRating", filter["Content Rating"], ContentRatingKeys)
	if #params == 1 then params[#params + 1] = ratings end
	addChoices(params, "publicationDemographic", filter.Demographic, DemographicKeys)
	addChoices(params, "status", filter["Publication Status"], StatusKeys)

	local language = LangCodes[filter["Original Language"]]
	if language and language ~= "" then
		params[#params + 1] = "&originalLanguage%5B%5D=" .. language
	end
	for _, group in ipairs({"Genre", "Theme"}) do
		local choices = filter[group] or {}
		if #(choices.include or {}) > 0 or #(choices.exclude or {}) > 0 then
			if not tagIds then
				local tags = request("/manga/tag")
				if not tags then return nil end
				tagIds = {}
				for _, tag in ipairs(tags.data) do
					local name = tag.attributes.name.en
					if name then tagIds[name] = tag.id end
				end
			end
			addChoices(params, "includedTags", choices.include, tagIds)
			addChoices(params, "excludedTags", choices.exclude, tagIds)
		end
	end
	return table.concat(params)
end

local function listManga(page, manga, query)
	local offset = (page - 1) * limit
	local result = request("/manga?limit=" .. limit .. "&offset=" .. offset ..
		"&includes%5B%5D=cover_art&hasAvailableChapters=true" ..
		languageParams("availableTranslatedLanguage") .. query)
	manga.NoPages = true
	if not result then return end
	for _, item in ipairs(result.data) do
		local titles = item.attributes.title
		local title = titles.en or titles["ja-ro"] or select(2, next(titles)) or item.id
		local cover = ""
		for _, relation in ipairs(item.relationships) do
			if relation.type == "cover_art" and relation.attributes and relation.attributes.fileName then
				cover = "https://uploads.mangadex.org/covers/" .. item.id .. "/" .. relation.attributes.fileName .. ".256.jpg"
				break
			end
		end
		local url = mangaDex.Link .. "/title/" .. item.id
		manga[#manga + 1] = CreateManga(title, item.id, cover, mangaDex.ID, url, url)
		coroutine.yield(false)
	end
	manga.NoPages = #result.data < limit or offset + limit >= result.total or offset + limit >= 10000
end

function mangaDex:getPopularManga(page, manga)
	listManga(page, manga, ratings .. "&order%5BfollowedCount%5D=desc")
end

function mangaDex:getLatestManga(page, manga)
	listManga(page, manga, ratings .. "&order%5BlatestUploadedChapter%5D=desc")
end

function mangaDex:searchManga(search, page, manga, filter)
	local params = searchParams(filter)
	if not params then
		manga.NoPages = true
		return
	end
	listManga(page, manga, "&title=" .. search .. params)
end

function mangaDex:getChapters(manga, chapters)
	local id = manga.Link:match("([%x%-]+)$")
	if not id then return end
	local offset = 0
	repeat
		local result = request("/manga/" .. id .. "/feed?limit=100&offset=" .. offset ..
			"&includeExternalUrl=0&order%5Bvolume%5D=desc&order%5Bchapter%5D=desc" .. ratings ..
			languageParams("translatedLanguage"))
		if not result then return end
		for _, item in ipairs(result.data) do
			local entry = item.attributes
			if not entry.externalUrl and entry.pages > 0 then
				local name = entry.volume and "Vol. " .. entry.volume .. " " or ""
				name = name .. (entry.chapter and "Ch. " .. entry.chapter or "Chapter")
				if entry.title and entry.title ~= "" then name = name .. " - " .. entry.title end
				chapters[#chapters + 1] = {
					Name = name .. " (" .. entry.translatedLanguage .. ")",
					Link = item.id,
					Manga = manga
				}
				coroutine.yield(false)
			end
		end
		offset = offset + #result.data
		if #result.data == 0 or offset >= result.total then return end
	until offset >= 10000
end

local function supported(file)
	return file:lower():match("%.jpe?g$") or file:lower():match("%.png$")
end

function mangaDex:prepareChapter(chapter, pages)
	local result = request("/at-home/server/" .. chapter.Link .. "?forcePort443=true")
	if not result or not result.baseUrl or not result.chapter then return end
	local data = result.chapter
	for index, original in ipairs(data.data or {}) do
		local compressed = (data.dataSaver or {})[index]
		local file, quality
		if compressed and supported(compressed) then
			file, quality = compressed, "data-saver"
		elseif supported(original) then
			file, quality = original, "data"
		else
			for i = #pages, 1, -1 do pages[i] = nil end
			Console.error("MangaDex: unsupported image format")
			return
		end
		pages[index] = {Link = result.baseUrl .. "/" .. quality .. "/" .. data.hash .. "/" .. file}
	end
end

function mangaDex:loadChapterPage(page, result)
	result.Link = page.Link
end
