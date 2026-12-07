---@class Parser
Parser = {
	getLatestManga = nil,
	getPopularManga = nil,
	getChapters = nil,
	prepareChapter = nil,
	loadChapterPage = nil,
	getMangaUrl = nil
}

---Hash table with all parsers
local parserTable = {}
---Cached Parser List
local cachedList = {}

---Local variable used in Parser functions
local is_parsers_list_updated = false

local listDirectory = System.listDirectory
local doesDirExist = System.doesDirExist

---@param Name string
---@param Link string
---@param Lang string
---@param ID integer
---@return Parser
---Creates/Updates Parser Object
function Parser:new(Name, Link, Lang, ID, Version)
	local p = {
		Name = Name,
		Link = Link,
		Lang = Lang,
		ID = ID,
		Version = Version or 0,
		isChanged = 0,
		Disabled = false
	}
	setmetatable(p, self)
	self.__index = self
	if parserTable[ID] and parserTable[ID].Version < p.Version then
		p.isUpdated = true
		p.isChanged = 1
	elseif parserTable[ID] == nil and LAUNCHED then
		p.isNew = true
		p.isChanged = 2
	end
	local message = 'Parser "' .. Name .. '" ' .. (parserTable[ID] and "Updated!" or "Loaded!") .. "!"
	Console.write(message)
	parserTable[ID] = p
	is_parsers_list_updated = true
	return p
end

---@param ID integer
---@return Parser
---Gives Parser Object by `ID`
function GetParserByID(ID)
	return parserTable[ID]
end

---@return table
---Gives Parser List
function GetParserList()
	if not is_parsers_list_updated then
		return cachedList
	end
	is_parsers_list_updated = false
	local list = {}
	for _, v in pairs(parserTable) do
		if (Settings.NSFW and v.NSFW or not v.NSFW) and not v.Disabled and (Settings.ParserLanguage == "DIF" or v.Lang == Settings.ParserLanguage or v.Lang == "DIF" or ((Settings.ParserLanguage == "CHN" or Settings.ParserLanguage == "JAP") and v.Lang == "RAW")) then
			list[#list + 1] = v
		end
	end
	cachedList = list
	table.sort(
		list,
		function(a, b)
			if Settings.FavouriteParsers[a.ID] == Settings.FavouriteParsers[b.ID] then
				if a.isChanged ~= b.isChanged then
					return a.isChanged > b.isChanged
				else
					return string.upper(a.ID) < string.upper(b.ID)
				end
			else
				return Settings.FavouriteParsers[a.ID] == true
			end
		end
	)
	return list
end

function GetParserLanguages()
	local t = {}
	for _, v in pairs(parserTable) do
		if not v.Disabled then
			t[v.Lang] = true
			for language in pairs(v.Languages or {}) do
				t[language] = true
			end
		end
	end
	t["DIF"] = nil
	if t["RAW"] then
		t["CHN"] = true
		t["JAP"] = true
	end
	t["RAW"] = nil
	local newLanguageList = {}
	for k, _ in pairs(t) do
		newLanguageList[#newLanguageList + 1] = k
	end
	table.sort(
		newLanguageList,
		function(a, b)
			return a < b
		end
	)
	table.insert(newLanguageList, 1, "DIF")
	return newLanguageList
end

---Sets update flag to `true`, for regenerating parsers list
function ChangeNSFW()
	is_parsers_list_updated = true
end

local function loadParsersFrom(path)
	if not doesDirExist(path) then return end
	for _, file in ipairs(listDirectory(path) or {}) do
		if not file.directory and file.name:match("%.lua$") then
			local ok, err = pcall(dofile, path .. file.name)
			if not ok then
				Console.error("Can't load " .. path .. file.name .. ": " .. err)
			end
		end
	end
end

function LoadCatalogParsers()
	loadParsersFrom("ux0:data/noboru/custom-parsers/")
	loadParsersFrom("app0:parsers/")
end

function FetchCatalogString(url, options)
	local response = {}
	options = options or {}
	Threads.insertTask(response, {Type = "StringRequest", Link = url, Table = response, Index = "string", Header1 = options.Header1, Cookie = options.Cookie})
	while Threads.check(response) do
		coroutine.yield(false)
	end
	local body = response.string or ""
	Console.write("Catalog HTTP " .. tostring(response.HttpStatus or "?") .. " (" .. #body .. " bytes): " .. url)
	if body == "" or (response.HttpStatus and response.HttpStatus >= 400) then
		Console.error("HTTP " .. tostring(response.HttpStatus or "?") .. ": " .. url)
		if response.HttpError and response.HttpError ~= "" then Console.error(response.HttpError) end
	end
	return body
end

function GetCatalogImageHeader(manga)
	local parser = GetParserByID(manga.ParserID)
	return parser and parser.ImageHeader
end

function EncodeCatalogQuery(value)
	return (value:gsub("[^%w%-%._~]", function(byte)
		return string.format("%%%02X", byte:byte())
	end))
end
