---Connection status of each catalog server ("checking", "online", "offline").
---A light StringRequest to parser.Link is queued at the end of Threads (addTask)
---so it never jumps ahead of the user's downloads. Results are cached CACHE_MS.
CatalogStatus = {}

local CACHE_MS = 5 * 60 * 1000

-- Captured before main.lua's sandbox
local Threads = Threads
local Timer = Timer
local Network = Network
local GetParserList = function(...) return GetParserList(...) end

local clock = Timer.new()
local statuses = {}

local function now()
	return Timer.getTime(clock)
end

local function key(id)
	return "CATALOG_STATUS_" .. tostring(id)
end

---Replaces the clock (tests)
function CatalogStatus._setClock(f)
	now = f
end

local function wifiEnabled()
	local ok, res = pcall(Threads.netActionUnSafe, Network.isWifiEnabled)
	return ok and res ~= false
end

local function finish(s)
	local body = s.T.Body or ""
	local http = tonumber(s.T.HttpStatus)
	s.http = http
	if #body > 0 and (not http or http < 400) then
		s.state = "online"
	else
		s.state = "offline"
	end
	s.checkedAt = now()
	s.T = nil
end

---Advances a pending check; returns the status table
local function poll(id)
	local s = statuses[id]
	if s and s.state == "checking" and s.T and not Threads.check(key(id)) then
		finish(s)
	end
	return s
end

---@param parser table
---@param force boolean|nil ignore the cache
function CatalogStatus.check(parser, force, wifi)
	if not parser or not parser.ID then
		return
	end
	local id = parser.ID
	local s = poll(id)
	if wifi == nil then
		wifi = wifiEnabled()
	end
	if not wifi then
		-- No Wi-Fi: offline right away, whatever the cache says
		if not (s and s.state == "checking") then
			statuses[id] = {state = "offline", checkedAt = now()}
		end
		return
	end
	if s then
		if s.state == "checking" then
			return
		end
		if not force and s.checkedAt and now() - s.checkedAt < CACHE_MS then
			return
		end
	end
	if not parser.Link or parser.Link == "" then
		statuses[id] = {state = "offline", checkedAt = now()}
		return
	end
	local T = {}
	statuses[id] = {state = "checking", T = T}
	local ok = Threads.addTask(key(id), {Type = "StringRequest", Link = parser.Link, Table = T, Index = "Body"})
	if not ok then
		statuses[id] = {state = "offline", checkedAt = now()}
	end
end

---@param force boolean|nil
function CatalogStatus.checkAll(force)
	local ok, list = pcall(GetParserList)
	if not ok or type(list) ~= "table" then
		return
	end
	local wifi = wifiEnabled()
	for _, p in ipairs(list) do
		CatalogStatus.check(p, force, wifi)
	end
end

---@return table {state, checkedAt, http}; state is "unknown" when never checked
function CatalogStatus.get(id)
	local s = poll(id)
	if not s then
		return {state = "unknown"}
	end
	return {state = s.state, checkedAt = s.checkedAt, http = s.http}
end
