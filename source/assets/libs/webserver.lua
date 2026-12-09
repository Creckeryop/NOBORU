---Minimal non-blocking HTTP server for uploading .cbz/.zip files from a PC browser.
---Loaded before the sandbox in main.lua, so everything it needs is captured here as locals.
---
---ASSUMPTIONS (based on Rinnegatamante's original lpp-vita, not verified on device):
--- * `Socket.createServerSocket(port, TCP_SOCKET)` needs the protocol (verified on device).
--- * Socket handles are pointers that may read as negative numbers (verified on device).
--- * `Socket.accept(s)` returns nil, 0 or an SCE error code when there is no pending connection.
--- * `Socket.receive(s, maxBytes)` returns "" (or nil) when there is no data available.
--- * `Socket.send(s, str)` sends the string; it may return the number of bytes sent.
---   If it returns a smaller number than #str we resend the rest, otherwise we assume all was sent.
--- * There is no reliable way to detect a closed peer, so idle connections are dropped by timeout.
---All socket calls are wrapped in pcall so a different binding only drops the connection.
WebServer = {}

local Socket = Socket
local Network = Network
local openFile = System.openFile
local writeFile = System.writeFile
local closeFile = System.closeFile
local deleteFile = System.deleteFile
local doesFileExist = System.doesFileExist
local doesDirExist = System.doesDirExist
local createDirectory = System.createDirectory
local rename = System.rename
local getFreeSpace = System.getFreeSpace
local readFile = System.readFile
local sizeFile = System.sizeFile
local FCREATE = FCREATE
local FREAD = FREAD
local extractFromZip = System.extractFromZip
local removeDirectory = RemoveDirectory
local statFile = System.statFile
local Json = Json

---utils.lua replaces string.sub with a UTF-8 aware version that drops invalid bytes and
---takes a length instead of an end index, so binary data must never go through :sub().
local sbyte, schar, concat = string.byte, string.char, table.concat
local function bsub(s, i, j)
	local len = #s
	j = (j == nil or j > len) and len or j
	if i < 1 then
		i = 1
	end
	if i > j then
		return ""
	end
	if i == 1 and j == len then
		return s
	end
	local parts = {}
	for p = i, j, 4096 do
		parts[#parts + 1] = schar(sbyte(s, p, math.min(p + 4095, j)))
	end
	return concat(parts)
end

local IMPORT_PATH = "ux0:data/noboru/import/"
local DEFAULT_PORT = 8080
local MAX_CONNECTIONS = 6
local FRAME_READ_BUDGET = 64 * 1024
local RECV_CHUNK = 16 * 1024
local SEND_CHUNK = 8 * 1024
local MAX_HEAD_SIZE = 8 * 1024
local IDLE_TIMEOUT = 30 -- seconds
local MAX_UPLOAD = 2 * 1024 * 1024 * 1024 - 1
local PAGE_PATH = "app0:assets/web/index.html"
local PAGE_OVERRIDE_PATH = "ux0:data/noboru/web/index.html"
local DATA_PATH = "ux0:data/noboru/"
local MAX_STATIC_FILE = 4 * 1024 * 1024

---Monotonic seconds. Timer (lpp-vita, ms) is preferred; os.clock is captured before the sandbox removes `os`.
local now
do
	local clock = os and os.clock
	if Timer and Timer.new and Timer.getTime then
		local ok, t = pcall(Timer.new)
		if ok and t then
			now = function()
				return Timer.getTime(t) / 1000
			end
		end
	end
	now = now or function()
		return clock and clock() or 0
	end
end

local server = nil
local port = DEFAULT_PORT
local connections = {}
local reservedNames = {}
local lastImport = nil
local lastError = nil
local idleFrames = 0
local cachedIP, cachedIPTime = nil, -1000

---Coexistence with the engine's FTP server (ftpvita, runs in its own threads):
---ASSUMPTION (not verified on device): every Socket.* call goes into the same SceNet stack that
---ftpvita uses, so polling accept() on every frame while nobody is connected is wasted work that
---may compete with FTP transfers. While idle we only poll every IDLE_POLL_FRAMES frames, accept
---at most one client per frame, and Network.getIPAddress is cached instead of being called from
---draw code on every frame.
local IDLE_POLL_FRAMES = 15
local IP_CACHE_SECONDS = 5

local ERROR_LOG = "ux0:data/noboru/webserver_error.txt"

---Writes a diagnostic report next to the app data, overwriting the previous one
local function writeErrorLog(msg)
	pcall(function()
		if doesFileExist(ERROR_LOG) then
			deleteFile(ERROR_LOG)
		end
		local lines = {msg}
		lines[#lines + 1] = "type(Socket)=" .. type(Socket) .. " TCP_SOCKET=" .. tostring(TCP_SOCKET) .. " UDP_SOCKET=" .. tostring(UDP_SOCKET)
		if Network and Network.getIPAddress then
			local okIp, ip = pcall(Network.getIPAddress)
			lines[#lines + 1] = "getIPAddress -> " .. tostring(okIp) .. " " .. tostring(ip)
		end
		if Threads and Threads.isNetworkHeld then
			lines[#lines + 1] = "isNetworkHeld=" .. tostring(Threads.isNetworkHeld())
		end
		local text = table.concat(lines, "\n") .. "\n"
		local f = openFile(ERROR_LOG, FCREATE)
		writeFile(f, text, #text)
		closeFile(f)
	end)
end

---Socket handles from this engine are pointers that read as negative numbers
---(seen on device: -2118725736 = 0x81B68E98). ASSUMPTION: real failures are SCE error
---codes 0x80xxxxxx (signed: -2147483648 .. -2130706433), nil, false or 0.
local function isSocketHandle(v)
	if v == nil or v == false then
		return false
	end
	if type(v) == "number" then
		if v == 0 then
			return false
		end
		if v < 0 and v < -2130706432 then
			return false
		end
	end
	return true
end

local function sockCall(foo, ...)
	if type(foo) ~= "function" then
		return false, "missing socket function"
	end
	return pcall(foo, ...)
end

local function closeSocket(s)
	if s and Socket then
		sockCall(Socket.close, s)
	end
end

---@param s string
---@return string
local function urlDecode(s)
	s = s:gsub("%+", " ")
	return (s:gsub(
		"%%(%x%x)",
		function(h)
			return string.char(tonumber(h, 16))
		end
	))
end

---@param s string
---@return string
local function jsonEscape(s)
	return (s:gsub(
		'[%c"\\]',
		function(c)
			if c == '"' then
				return '\\"'
			elseif c == "\\" then
				return "\\\\"
			end
			return string.format("\\u%04x", c:byte())
		end
	))
end

---Strips path separators, `..`, `:` and control chars. Returns nil if nothing usable is left
---or the extension is not .cbz/.zip
---@param name string
---@return string|nil
local function sanitizeName(name)
	if type(name) ~= "string" then
		return nil
	end
	name = name:gsub("[/\\:%c]", "_"):gsub("%.%.+", "_")
	name = name:gsub("^[%s%.]+", ""):gsub("%s+$", "")
	if #name > 200 then
		local ext = name:match("(%.[^%.]+)$") or ""
		name = bsub(name, 1, 200 - #ext) .. ext
	end
	local lower = name:lower()
	if not (lower:find("%.cbz$") or lower:find("%.zip$")) then
		return nil
	end
	if name:match("^(.*)%.[^%.]+$") == "" then
		return nil
	end
	return name
end

local function nameTaken(name)
	return reservedNames[name] or doesFileExist(IMPORT_PATH .. name) or doesFileExist(IMPORT_PATH .. name .. ".part")
end

---Adds " (n)" before the extension until the name is free
local function uniqueName(name)
	if not nameTaken(name) then
		return name
	end
	local base, ext = name:match("^(.*)(%.[^%.]+)$")
	for i = 1, 999 do
		local candidate = base .. " (" .. i .. ")" .. ext
		if not nameTaken(candidate) then
			return candidate
		end
	end
	return nil
end

---Parses an HTTP request head (without the trailing blank line)
---@return table|nil request {method, path, query, headers}
local function parseHead(head)
	local requestLine, rest = head:match("^([^\r\n]*)\r?\n?(.*)$")
	local method, target = (requestLine or ""):match("^(%u+)%s+(%S+)%s+HTTP/%d%.%d$")
	if not method then
		return nil
	end
	local path, query = target:match("^([^%?]*)%??(.*)$")
	local headers = {}
	for line in (rest .. "\n"):gmatch("([^\r\n]*)\r?\n") do
		local k, v = line:match("^([^:]+):%s*(.-)%s*$")
		if k then
			headers[k:lower()] = v
		end
	end
	local params = {}
	for pair in query:gmatch("[^&]+") do
		local k, v = pair:match("^([^=]*)=?(.*)$")
		params[urlDecode(k)] = urlDecode(v)
	end
	return {method = method, path = path, query = params, headers = headers}
end

local STATUS = {
	[200] = "OK",
	[202] = "Accepted",
	[400] = "Bad Request",
	[404] = "Not Found",
	[405] = "Method Not Allowed",
	[409] = "Conflict",
	[411] = "Length Required",
	[413] = "Payload Too Large",
	[502] = "Bad Gateway",
	[504] = "Gateway Timeout",
	[431] = "Request Header Fields Too Large",
	[500] = "Internal Server Error",
	[507] = "Insufficient Storage"
}

local function buildResponse(code, contentType, body)
	return table.concat(
		{
			"HTTP/1.1 " .. code .. " " .. (STATUS[code] or "Unknown"),
			"Content-Type: " .. contentType,
			"Content-Length: " .. #body,
			"Cache-Control: no-store",
			"Connection: close",
			"",
			body
		},
		"\r\n"
	)
end

local function jsonResponse(code, ok, name, err)
	local body = '{"ok":' .. tostring(ok)
	if name then
		body = body .. ',"name":"' .. jsonEscape(name) .. '"'
	end
	if err then
		body = body .. ',"error":"' .. jsonEscape(err) .. '"'
	end
	return buildResponse(code, "application/json", body .. "}")
end

local PAGE = [[<!DOCTYPE html>
<html><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>NOBORU upload</title>
<style>
body{font-family:sans-serif;max-width:640px;margin:40px auto;padding:0 16px;background:#f4f4f4;color:#222}
h1{font-size:22px}.box{background:#fff;border-radius:8px;padding:16px;box-shadow:0 1px 3px #0002}
button{padding:8px 16px;margin-top:12px}li{margin:4px 0}.ok{color:#2a7}.err{color:#c33}
progress{width:100%}
</style></head><body>
<h1>NOBORU &middot; upload CBZ/ZIP</h1>
<div class="box">
<form id="f"><input type="file" id="file" accept=".cbz,.zip" multiple><br><button type="submit">Upload</button></form>
<progress id="p" value="0" max="1"></progress>
<ul id="log"></ul>
</div>
<script>
var q=[],busy=false,log=document.getElementById('log'),bar=document.getElementById('p');
function line(t,c){var li=document.createElement('li');li.textContent=t;if(c)li.className=c;log.appendChild(li);return li;}
function next(){
 if(busy||!q.length)return;busy=true;var file=q.shift(),li=line(file.name+' ...');
 var x=new XMLHttpRequest();x.open('POST','/upload?name='+encodeURIComponent(file.name));
 x.upload.onprogress=function(e){if(e.lengthComputable){bar.value=e.loaded/e.total;}};
 x.onload=function(){var r={};try{r=JSON.parse(x.responseText)}catch(e){}
  if(x.status==200&&r.ok){li.textContent=r.name+' - OK, importing';li.className='ok'}
  else{li.textContent=file.name+' - error: '+(r.error||x.status);li.className='err'}
  busy=false;next();};
 x.onerror=function(){li.textContent=file.name+' - connection error';li.className='err';busy=false;next();};
 x.send(file);
}
document.getElementById('f').onsubmit=function(e){e.preventDefault();
 var fs=document.getElementById('file').files;for(var i=0;i<fs.length;i++){
  if(/\.(cbz|zip)$/i.test(fs[i].name))q.push(fs[i]);else line(fs[i].name+' - only .cbz/.zip','err');}
 next();};
</script></body></html>]]

---Releases upload resources; deletes the .part file unless `keep`
local function abortUpload(c)
	if c.fh then
		pcall(closeFile, c.fh)
		c.fh = nil
	end
	if c.partPath then
		if doesFileExist(c.partPath) then
			pcall(deleteFile, c.partPath)
		end
		c.partPath = nil
	end
	if c.name then
		reservedNames[c.name] = nil
		c.name = nil
	end
	c.mem = nil
	c.onBody = nil
end

local function respond(c, data)
	c.out = data
	c.outPos = 1
	c.state = "send"
end

local function fail(c, code, err)
	lastError = tostring(err)
	abortUpload(c)
	respond(c, jsonResponse(code, false, nil, err))
end

local function finishUpload(c)
	pcall(closeFile, c.fh)
	c.fh = nil
	local final = IMPORT_PATH .. c.name
	local ok = pcall(rename, c.partPath, final)
	if not ok or not doesFileExist(final) then
		return fail(c, 500, "rename failed")
	end
	c.partPath = nil
	local name = c.name
	reservedNames[name] = nil
	c.name = nil
	if ChapterSaver and ChapterSaver.importManga then
		local suc, err = pcall(ChapterSaver.importManga, final)
		if not suc then
			lastError = "import: " .. tostring(err)
			if Console then
				Console.error("WebServer import: " .. tostring(err))
			end
		end
	end
	lastImport = name
	if Notifications and Notifications.push then
		pcall(Notifications.push, "Uploaded: " .. name)
	end
	respond(c, jsonResponse(200, true, name))
end

local function writeBody(c, data)
	if #data == 0 then
		return true
	end
	if #data > c.remaining then
		data = bsub(data, 1, c.remaining)
	end
	if c.mem then
		c.mem[#c.mem + 1] = data
		c.remaining = c.remaining - #data
		if c.remaining <= 0 then
			local body, cb = concat(c.mem), c.onBody
			c.mem, c.onBody = nil, nil
			local ok, err = pcall(cb, c, body)
			if not ok then
				fail(c, 500, tostring(err))
			end
		end
		return true
	end
	local ok = pcall(writeFile, c.fh, data, #data)
	if not ok then
		fail(c, 500, "write failed")
		return false
	end
	c.remaining = c.remaining - #data
	if c.remaining <= 0 then
		finishUpload(c)
	end
	return true
end

local function startUpload(c, req, leftover)
	local length = tonumber(req.headers["content-length"] or "")
	if not length or length < 0 or length ~= math.floor(length) then
		return fail(c, 411, "Content-Length required")
	end
	if length == 0 or length > MAX_UPLOAD then
		return fail(c, 413, "bad size")
	end
	local name = sanitizeName(req.query.name)
	if not name then
		return fail(c, 400, "name must end with .cbz or .zip")
	end
	if getFreeSpace then
		local ok, free = pcall(getFreeSpace, "ux0:")
		if ok and type(free) == "number" and free < length + 10 * 1024 * 1024 then
			return fail(c, 507, "not enough free space")
		end
	end
	if doesDirExist and createDirectory and not doesDirExist(IMPORT_PATH) then
		pcall(createDirectory, IMPORT_PATH)
	end
	name = uniqueName(name)
	if not name then
		return fail(c, 409, "name already exists")
	end
	reservedNames[name] = true
	c.name = name
	c.partPath = IMPORT_PATH .. name .. ".part"
	local ok, fh = pcall(openFile, c.partPath, FCREATE)
	if not ok or not fh then
		return fail(c, 500, "cannot create file")
	end
	c.fh = fh
	c.total = length
	c.remaining = length
	c.state = "body"
	writeBody(c, leftover)
end

---Reads a whole (small) file. Returns nil if missing or too big
local function readWhole(path, max)
	max = max or MAX_STATIC_FILE
	if not doesFileExist(path) then
		return nil
	end
	local ok, data =
		pcall(
		function()
			local fh = openFile(path, FREAD)
			local size = sizeFile(fh)
			local d = nil
			if size > 0 and size <= max then
				d = readFile(fh, size)
			end
			closeFile(fh)
			return d
		end
	)
	return ok and data or nil
end

---Guesses an image content type from its first bytes (covers are saved as "cover.image")
local function imageType(data)
	local b1, b2, b3, b4 = sbyte(data, 1, 4)
	if b1 == 0xFF and b2 == 0xD8 then
		return "image/jpeg"
	elseif b1 == 0x89 and b2 == 0x50 then
		return "image/png"
	elseif b1 == 0x47 and b2 == 0x49 then
		return "image/gif"
	elseif b1 == 0x42 and b2 == 0x4D then
		return "image/bmp"
	elseif b1 == 0x52 and b2 == 0x49 and b3 == 0x46 and b4 == 0x46 then
		return "image/webp"
	end
	return "application/octet-stream"
end

local function mangaKey(m)
	return ((m.ParserID or "") .. (m.Link or "")):gsub("%p", "")
end

local function libraryJSON()
	local list = {}
	local ok, mangas = pcall(Database.getMangaList)
	if ok and type(mangas) == "table" then
		for _, m in ipairs(mangas) do
			list[#list + 1] =
				table.concat(
				{
					'{"key":"',
					jsonEscape(mangaKey(m)),
					'","name":"',
					jsonEscape(tostring(m.Name or "")),
					'","source":"',
					jsonEscape(tostring(m.ParserID or "")),
					'","location":"',
					jsonEscape(tostring(m.Location or "ux0")),
					'"}'
				}
			)
		end
	end
	return "[" .. table.concat(list, ",") .. "]"
end

local function statusJSON()
	local free = -1
	if getFreeSpace then
		local ok, f = pcall(getFreeSpace, "ux0:")
		if ok and type(f) == "number" then
			free = f
		end
	end
	local count = 0
	local ok, mangas = pcall(Database.getMangaList)
	if ok and type(mangas) == "table" then
		count = #mangas
	end
	local importing = 0
	if type(Downloading) == "table" then
		for _, d in pairs(Downloading) do
			if type(d) == "table" and d.Type == "Import" then
				importing = importing + 1
			end
		end
	end
	return string.format('{"free":%d,"library":%d,"importing":%d,"maxUpload":%d}', free, count, importing, MAX_UPLOAD)
end

local function handleGet(c, req)
	local path = req.path
	if path == "/" or path == "/index.html" then
		-- A copy in ux0:data wins so the page can be updated over Noboru's own FTP while the app runs
		-- (the app folder is locked then). Delete ux0:data/noboru/web/index.html to go back to the bundled page.
		return respond(c, buildResponse(200, "text/html; charset=utf-8", readWhole(PAGE_OVERRIDE_PATH) or readWhole(PAGE_PATH) or PAGE))
	elseif path == "/api/library" then
		return respond(c, buildResponse(200, "application/json", libraryJSON()))
	elseif path == "/api/status" then
		return respond(c, buildResponse(200, "application/json", statusJSON()))
	end
	local key = path:match("^/cover/([%w_]+)$")
	if key then
		local data = readWhole(DATA_PATH .. "cache/" .. key .. "/custom_cover.image") or readWhole(DATA_PATH .. "cache/" .. key .. "/cover.image")
		if not data then
			return respond(c, buildResponse(404, "text/plain", "Not Found"))
		end
		return respond(c, buildResponse(200, imageType(data), data))
	end
	return respond(c, buildResponse(404, "text/plain", "Not Found"))
end

------------------------------------------------------------------------------
-- Library management API (/api/manga/<key>...)
--
-- ASSUMPTIONS (not verifiable without the Vita):
--  * Database.getMangaList() returns the live manga tables, so changing m.Name and
--    calling Database.save() renames it (the key is ParserID..Link, never Name).
--  * Cache.loadChapters(manga, true) returns every chapter in display order with
--    chapter.Manga set; it returns {} when the manga is not in the cache.
--  * System.extractFromZip(zip, entry, dest) is synchronous.
--  * catalogs.lua shows a custom cover when CustomCovers has an entry for the manga and
--    cache/<key>/custom_cover.image exists, so we write that file and register {Path=...}.
------------------------------------------------------------------------------
local MAX_JSON_BODY = 64 * 1024
local MAX_COVER_BODY = MAX_STATIC_FILE
local TEMP_PATH = DATA_PATH .. "temp/"

local function apiError(c, code, err)
	return respond(c, jsonResponse(code, false, nil, err))
end

local function apiOk(c, code, extra)
	return respond(c, buildResponse(code or 200, "application/json", '{"ok":true' .. (extra or "") .. "}"))
end

local function writeWhole(path, data)
	if doesFileExist(path) then
		deleteFile(path)
	end
	local fh = openFile(path, FCREATE)
	writeFile(fh, data, #data)
	closeFile(fh)
end

local function findManga(key)
	local ok, mangas = pcall(Database.getMangaList)
	if ok and type(mangas) == "table" then
		for _, m in ipairs(mangas) do
			if mangaKey(m) == key then
				return m
			end
		end
	end
	return nil
end

local function loadChapters(manga)
	if not (Cache and Cache.loadChapters) then
		return {}
	end
	local ok, list = pcall(Cache.loadChapters, manga, true)
	return ok and type(list) == "table" and list or {}
end

local function saverCall(name, ...)
	local f = ChapterSaver and ChapterSaver[name]
	if not f then
		return false, nil
	end
	return pcall(f, ...)
end

local function isDownloaded(ch)
	local ok, r = saverCall("check", ch)
	return ok and r and true or false
end

local function isDownloading(ch)
	local ok, r = saverCall("is_downloading", ch)
	return ok and r and true or false
end

-- Downloads panel: the app's queue (ChapterSaver.getDownloadingList) plus a short history of
-- the chapters queued from the web, so the page can show "done" or "failed" after they leave it.
local trackedDownloads = {}
local recentDownloads = {}
local MAX_RECENT = 20

local function downloadId(mangaName, chapterName)
	return tostring(mangaName or "") .. "\31" .. tostring(chapterName or "")
end

local function trackDownload(manga, ch)
	local id = downloadId(manga and manga.Name, ch and ch.Name)
	trackedDownloads[id] = {manga = manga and manga.Name or "", chapter = ch and ch.Name or "", ch = ch}
end

local function downloadingList()
	local ok, list = saverCall("getDownloadingList")
	return ok and type(list) == "table" and list or {}
end

local function downloadsJSON()
	local list = downloadingList()
	local active, seen = {}, {}
	for i, item in ipairs(list) do
		if type(item) == "table" then
			local id = downloadId(item.MangaName, item.ChapterName)
			seen[id] = true
			active[#active + 1] =
				table.concat(
				{
					'{"id":"',
					jsonEscape(id),
					'","manga":"',
					jsonEscape(tostring(item.MangaName or "")),
					'","chapter":"',
					jsonEscape(tostring(item.ChapterName or "")),
					'","type":"',
					jsonEscape(tostring(item.Type or "Download")),
					'","running":',
					tostring(i == 1),
					',"page":',
					tostring(tonumber(item.page) or 0),
					',"pages":',
					tostring(tonumber(item.page_count) or 0),
					"}"
				}
			)
		end
	end
	for id, t in pairs(trackedDownloads) do
		if not seen[id] then
			trackedDownloads[id] = nil
			table.insert(recentDownloads, 1, {manga = t.manga, chapter = t.chapter, ok = isDownloaded(t.ch)})
			recentDownloads[MAX_RECENT + 1] = nil
		end
	end
	local recent = {}
	for i, r in ipairs(recentDownloads) do
		recent[i] = '{"manga":"' .. jsonEscape(r.manga) .. '","chapter":"' .. jsonEscape(r.chapter) .. '","ok":' .. tostring(r.ok) .. "}"
	end
	return '{"ok":true,"active":[' .. table.concat(active, ",") .. '],"recent":[' .. table.concat(recent, ",") .. "]}"
end

local function cancelDownload(id)
	for _, item in ipairs(downloadingList()) do
		if type(item) == "table" and downloadId(item.MangaName, item.ChapterName) == id then
			local ok = saverCall("stopByListItem", item)
			return ok
		end
	end
	return false
end

WebServer._downloadsJSON = downloadsJSON

local function bookmarkOf(manga, ch)
	if not (Cache and Cache.getBookmark) then
		return "null"
	end
	if Cache.BookmarksLoaded and Cache.loadBookmarks and not Cache.BookmarksLoaded(manga) then
		pcall(Cache.loadBookmarks, manga)
	end
	local ok, b = pcall(Cache.getBookmark, ch)
	if ok and b == true then
		return "true"
	elseif ok and type(b) == "number" then
		return tostring(math.floor(b))
	end
	return "null"
end

---Page list of a downloaded/imported chapter. The last result is memoised because the
---reader asks for every page and listing a zip is not free.
local pageMemo = {}
local function chapterPages(ch)
	local ok, k = saverCall("getKey", ch)
	k = ok and k or tostring(ch)
	if pageMemo.key == k then
		return pageMemo.pages
	end
	local suc, t = saverCall("getChapter", ch)
	local pages = {}
	if suc and type(t) == "table" then
		for _, p in ipairs(t) do
			if type(p) == "table" and type(p.Path) == "string" then
				pages[#pages + 1] = p
			end
		end
	end
	pageMemo = {key = k, pages = pages}
	return pages
end

---Original file/folder of an imported manga inside ux0:data/noboru/import/, if any.
---ASSUMPTION: the first page path of the first chapter (custom.txt) points into it.
local function findImportFile(manga, chapters)
	if manga.ParserID ~= "IMPORTED" or not chapters[1] then
		return nil
	end
	local p = chapterPages(chapters[1])[1]
	return p and p.Path:match("^(" .. IMPORT_PATH:gsub("%p", "%%%0") .. "[^/]+)") or nil
end

local function mangaJSON(manga)
	local chapters = loadChapters(manga)
	local list = {}
	for i, ch in ipairs(chapters) do
		local ok, k = saverCall("getKey", ch)
		list[i] =
			table.concat(
			{
				'{"index":',
				i,
				',"name":"',
				jsonEscape(tostring(ch.Name or ("#" .. i))),
				'","key":"',
				jsonEscape(ok and tostring(k) or ""),
				'","downloaded":',
				tostring(isDownloaded(ch)),
				',"downloading":',
				tostring(isDownloading(ch)),
				',"bookmark":',
				bookmarkOf(manga, ch),
				"}"
			}
		)
	end
	local importFile = findImportFile(manga, chapters)
	return table.concat(
		{
			'{"key":"',
			jsonEscape(mangaKey(manga)),
			'","name":"',
			jsonEscape(tostring(manga.Name or "")),
			'","source":"',
			jsonEscape(tostring(manga.ParserID or "")),
			'","location":"',
			jsonEscape(tostring(manga.Location or "ux0")),
			'","imported":',
			tostring(manga.ParserID == "IMPORTED"),
			',"importFile":',
			importFile and ('"' .. jsonEscape(importFile:match("[^/]+$")) .. '"') or "null",
			',"chapters":[',
			table.concat(list, ","),
			"]}"
		}
	)
end

---Decodes the "name" string of a JSON object. Uses the Json lib (dkjson, loaded by main.lua
---before this module) when present, otherwise a minimal byte-level parser (never :sub).
local function jsonName(body)
	if Json and Json.decode then
		local ok, t = pcall(Json.decode, body)
		if ok and type(t) == "table" then
			return type(t.name) == "string" and t.name or nil
		end
		return nil
	end
	local _, e = body:find('"name"%s*:%s*"')
	if not e then
		return nil
	end
	local esc = {[34] = '"', [92] = "\\", [47] = "/", [98] = "\b", [102] = "\f", [110] = "\n", [114] = "\r", [116] = "\t"}
	local out, i, len = {}, e + 1, #body
	while i <= len do
		local b = sbyte(body, i)
		if b == 34 then
			return concat(out)
		elseif b == 92 then
			local n = sbyte(body, i + 1)
			if n == 117 then
				local hex = body:match("^%x%x%x%x", i + 2)
				if not hex then
					return nil
				end
				local cp = tonumber(hex, 16)
				if utf8 and utf8.char then
					out[#out + 1] = utf8.char(cp)
				elseif cp < 128 then
					out[#out + 1] = schar(cp)
				end
				i = i + 6
			elseif n and esc[n] then
				out[#out + 1] = esc[n]
				i = i + 2
			else
				return nil
			end
		else
			out[#out + 1] = schar(b)
			i = i + 1
		end
	end
	return nil
end

---Collects a small request body in memory (Content-Length required), then calls cb(c, body)
local function readBody(c, req, leftover, max, cb)
	local length = tonumber(req.headers["content-length"] or "")
	if not length or length < 0 or length ~= math.floor(length) then
		return apiError(c, 411, "Content-Length required")
	end
	if length > max then
		return apiError(c, 413, "body too large")
	end
	if length == 0 then
		return cb(c, "")
	end
	c.mem, c.onBody, c.remaining, c.state = {}, cb, length, "body"
	writeBody(c, leftover)
end

local function deleteManga(c, manga, withFiles)
	local chapters = loadChapters(manga)
	local importFile = withFiles and findImportFile(manga, chapters) or nil
	saverCall("stopList", chapters, true)
	for _, ch in ipairs(chapters) do
		if isDownloaded(ch) then
			saverCall("delete", ch, true)
		end
	end
	pcall(Database.removeManga, manga)
	if CustomCovers and CustomCovers.hasCustomCover and CustomCovers.hasCustomCover(manga) then
		pcall(CustomCovers.setMangaCover, manga, nil)
	end
	if Cache then
		if Cache.clearBookmarks then
			pcall(Cache.clearBookmarks, manga)
		end
		if Cache.removeHistory then
			pcall(Cache.removeHistory, manga)
		end
		if Cache.removeManga then
			pcall(Cache.removeManga, manga)
		end
	end
	pageMemo = {}
	local removed = false
	if importFile then
		local info = statFile and select(2, pcall(statFile, importFile))
		if type(info) == "table" and info.directory then
			removed = removeDirectory and pcall(removeDirectory, importFile) or false
		elseif doesFileExist(importFile) then
			removed = pcall(deleteFile, importFile)
		end
	end
	return apiOk(c, 200, ',"fileRemoved":' .. tostring(removed and true or false))
end

local function renameManga(c, manga, body)
	local name = jsonName(body)
	if type(name) ~= "string" then
		return apiError(c, 400, 'expected {"name":"..."}')
	end
	name = name:gsub("%c", " "):gsub("^%s+", ""):gsub("%s+$", "")
	if name == "" or #name > 300 then
		return apiError(c, 400, "invalid name")
	end
	-- The key is ParserID..Link, so renaming never changes where data is stored
	manga.Name = name
	pcall(Database.save)
	if Cache and Cache.getManga then
		local ok, all = pcall(Cache.getManga)
		local cached = ok and type(all) == "table" and all[mangaKey(manga)]
		if type(cached) == "table" and cached ~= manga then
			cached.Name = name
		end
		if Cache.save then
			pcall(Cache.save)
		end
	end
	return respond(c, jsonResponse(200, true, name))
end

local function setCover(c, manga, body)
	if #body == 0 or imageType(body) == "application/octet-stream" then
		return apiError(c, 400, "unsupported image")
	end
	local key = mangaKey(manga)
	local dir = DATA_PATH .. "cache/" .. key
	if doesDirExist and createDirectory and not doesDirExist(dir) then
		pcall(createDirectory, dir)
	end
	local ok = pcall(writeWhole, dir .. "/custom_cover.image", body)
	if not ok then
		return apiError(c, 500, "write failed")
	end
	if CustomCovers and CustomCovers.setMangaCover then
		pcall(CustomCovers.setMangaCover, manga, {Path = "cache/" .. key .. "/custom_cover.image"})
	end
	manga.ImageDownload = nil
	return apiOk(c, 200)
end

local function servePage(c, page)
	local data
	if page.Extract then
		if not extractFromZip then
			return apiError(c, 500, "zip extraction unavailable")
		end
		if doesDirExist and createDirectory and not doesDirExist(TEMP_PATH) then
			pcall(createDirectory, TEMP_PATH)
		end
		local dest = TEMP_PATH .. "web_page.image"
		if doesFileExist(dest) then
			pcall(deleteFile, dest)
		end
		pcall(extractFromZip, page.Path, page.Extract, dest)
		data = readWhole(dest)
		if doesFileExist(dest) then
			pcall(deleteFile, dest)
		end
	else
		local path = page.Path
		if not path:find("^%w+:") then
			path = DATA_PATH .. path
		end
		data = readWhole(path)
	end
	if not data then
		return apiError(c, 404, "page not available")
	end
	return respond(c, buildResponse(200, imageType(data), data))
end

local function handleChapter(c, req, manga, ch, sub)
	local m = req.method
	if sub == "" then
		if m ~= "DELETE" then
			return apiError(c, 405, "method not allowed")
		end
		if manga.ParserID == "IMPORTED" then
			return apiError(c, 400, "imported chapters are removed with the manga")
		end
		saverCall("stop", ch, true)
		saverCall("delete", ch, true)
		pageMemo = {}
		return apiOk(c, 200)
	elseif sub == "/download" then
		if m ~= "POST" then
			return apiError(c, 405, "method not allowed")
		end
		if manga.ParserID == "IMPORTED" then
			return apiError(c, 400, "imported manga cannot be downloaded")
		end
		if isDownloaded(ch) then
			return apiError(c, 409, "already downloaded")
		end
		if not isDownloading(ch) then
			local ok, err = saverCall("downloadChapter", ch)
			if not ok then
				return apiError(c, 500, tostring(err or "download unavailable"))
			end
		end
		trackDownload(manga, ch)
		return apiOk(c, 202)
	elseif m ~= "GET" then
		return apiError(c, 405, "method not allowed")
	elseif sub == "/pages" then
		local pages = isDownloaded(ch) and chapterPages(ch) or {}
		return apiOk(c, 200, ',"pages":' .. #pages)
	end
	local i = tonumber(sub:match("^/page/(%d+)$") or "")
	if not i then
		return apiError(c, 404, "not found")
	end
	local page = isDownloaded(ch) and chapterPages(ch)[i]
	if not page then
		return apiError(c, 404, "page not found")
	end
	return servePage(c, page)
end

local function handleManga(c, req, leftover)
	local key, tail = req.path:match("^/api/manga/([%w_]+)(.*)$")
	if not key then
		return apiError(c, 404, "not found")
	end
	local manga = findManga(key)
	if not manga then
		return apiError(c, 404, "manga not found")
	end
	local m = req.method
	if tail == "" then
		if m == "GET" then
			return respond(c, buildResponse(200, "application/json", mangaJSON(manga)))
		elseif m == "DELETE" then
			return deleteManga(c, manga, req.query.files == "1")
		elseif m == "PATCH" then
			return readBody(c, req, leftover, MAX_JSON_BODY, function(cc, body)
				renameManga(cc, manga, body)
			end)
		end
		return apiError(c, 405, "method not allowed")
	elseif tail == "/cover" then
		if m ~= "PUT" then
			return apiError(c, 405, "method not allowed")
		end
		return readBody(c, req, leftover, MAX_COVER_BODY, function(cc, body)
			setCover(cc, manga, body)
		end)
	end
	local n, sub = tail:match("^/chapter/(%d+)(.*)$")
	local ch = n and loadChapters(manga)[tonumber(n)]
	if not ch then
		return apiError(c, 404, "chapter not found")
	end
	return handleChapter(c, req, manga, ch, sub)
end

------------------------------------------------------------------------------
-- Catalog browsing and image proxy (/api/catalogs, /api/catalog/...)
--
-- The Vita runs the app's own parsers through ParserManager; the browser only sees JSON
-- and images served by this server (the catalog sites send no CORS headers).
--
-- DESIGN: deferred responses. A request whose answer needs async work (a parser task or
-- a download) puts its connection in the "wait" state with a poll function. update()
-- calls it once per frame; when it returns a response string, that response is sent.
-- After WAIT_TIMEOUT seconds the connection gets a 504 and its work is cancelled.
-- Chosen over POST-job + GET-polling because <img src> can point straight at a proxied
-- image and abandoned work cannot leak: it lives only as long as its connection
-- (closeConnection calls c.cancel). A poll may chain into a new wait by calling
-- waitFor again and returning nil (page list -> page image).
--
-- Mangas and chapters are referenced by numeric ids from an in-memory cache
-- (catalogItems); the Lua tables never leave the Vita. Only the last MAX_CATALOG_ITEMS
-- mangas are kept, so ids from an old page eventually return 404.
--
-- ASSUMPTIONS (not verifiable without the Vita):
--  * ParserManager.getMangaListAsync / getChaptersAsync / prepareChapter / getPageImage
--    set Table.Done = true when their coroutine ends, even if the parser failed.
--  * getPageImage leaves Link, Header1..4 and Cookie in the table (loadChapterPage), and
--    Threads.addTask accepts such a table as Link (taskete unpacks headers and cookie).
--  * A FileDownload task is finished when Threads.check(key) becomes false; a failed
--    download leaves no file or an empty one.
--  * Threads and ParserManager only advance while the app is not fading in
--    (main.lua update), so requests wait during the first second after launch.
------------------------------------------------------------------------------
local WAIT_TIMEOUT = 60
local MAX_CATALOG_ITEMS = 600
local MAX_PROXIES = 2
local MAX_PROXY_FILE = 12 * 1024 * 1024
local MODES = {popular = {"Popular", "getPopularManga"}, latest = {"Latest", "getLatestManga"}, search = {"Search", "searchManga"}}

local catalogItems = {}
local nextItemId = 0
local proxySlots = {}

local function jstr(v)
	return '"' .. jsonEscape(tostring(v or "")) .. '"'
end

local function waitFor(c, poll, cancel)
	c.state = "wait"
	c.waitStart = now()
	c.poll = poll
	c.cancel = cancel
end

---Called from update() for connections in the "wait" state. Returns true to drop it.
function WebServer._pollWait(c, t)
	local poll = c.poll
	local ok, res = pcall(poll)
	if not ok then
		lastError = "catalog: " .. tostring(res)
		res = jsonResponse(500, false, nil, tostring(res))
	elseif not res and c.poll == poll and t - c.waitStart > WAIT_TIMEOUT then
		res = jsonResponse(504, false, nil, "timeout")
	end
	if res then
		if c.cancel then
			pcall(c.cancel)
		end
		c.poll, c.cancel = nil, nil
		c.lastActive = now()
		respond(c, res)
	end
	return false
end

local function parserOf(id)
	if not GetParserByID or not id then
		return nil
	end
	return GetParserByID(id) or GetParserByID(tonumber(id) or false)
end

local function addItem(manga)
	nextItemId = nextItemId + 1
	catalogItems[nextItemId] = {manga = manga}
	catalogItems[nextItemId - MAX_CATALOG_ITEMS] = nil
	return nextItemId
end

---"online" | "offline" | "checking" | "unknown"
local function catalogStatus(id)
	if not CatalogStatus then
		return "unknown"
	end
	local ok, st = pcall(CatalogStatus.get, id)
	return ok and type(st) == "table" and st.state or "unknown"
end

---Same list the app shows (GetParserList applies the NSFW and language settings)
local function catalogsJSON()
	local list = {}
	local ok, parsers = pcall(GetParserList)
	if ok and type(parsers) == "table" then
		for _, p in ipairs(parsers) do
			local modes = {}
			for _, m in ipairs({"popular", "latest", "search"}) do
				if p[MODES[m][2]] then
					modes[#modes + 1] = '"' .. m .. '"'
				end
			end
			list[#list + 1] = table.concat({'{"id":', jstr(p.ID), ',"name":', jstr(p.Name), ',"lang":', jstr(p.Lang), ',"nsfw":', tostring(p.NSFW and true or false), ',"link":', jstr(p.Link), ',"modes":[', table.concat(modes, ","), '],"status":', jstr(catalogStatus(p.ID)), "}"})
		end
	end
	return "[" .. table.concat(list, ",") .. "]"
end

---Runs a ParserManager task for this connection; finish(T) builds the response
local function parserWait(c, start, finish)
	local T = {}
	local ok, err = pcall(start, T)
	if not ok then
		return apiError(c, 500, tostring(err))
	end
	waitFor(
		c,
		function()
			if T.Done then
				c.cancel = nil
				return finish(T)
			elseif not ParserManager.check(T) then
				return jsonResponse(502, false, nil, "catalog task failed")
			end
		end,
		function()
			if not T.Done then
				pcall(ParserManager.remove, T)
			end
		end
	)
end

local function listCatalog(c, req)
	local parser = parserOf(req.query.id)
	if not parser then
		return apiError(c, 404, "catalog not found")
	end
	local mode = MODES[req.query.mode or ""]
	if not mode or not parser[mode[2]] then
		return apiError(c, 400, "mode not supported")
	end
	local query = req.query.q or ""
	if mode[1] == "Search" and not query:find("%S") then
		return apiError(c, 400, "empty search")
	end
	local page = math.max(1, math.floor(tonumber(req.query.page or "") or 1))
	parserWait(
		c,
		function(T)
			ParserManager.getMangaListAsync(mode[1], parser, page, T, query)
		end,
		function(T)
			local items = {}
			for _, m in ipairs(T) do
				if type(m) == "table" and m.Name and m.Link then
					items[#items + 1] = '{"id":' .. addItem(m) .. ',"name":' .. jstr(m.Name) .. "}"
				end
			end
			return buildResponse(200, "application/json", '{"items":[' .. table.concat(items, ",") .. '],"noPages":' .. tostring(T.NoPages and true or false) .. "}")
		end
	)
end

local function catalogMangaJSON(id, item)
	local list = {}
	for i, ch in ipairs(item.chapters) do
		local ok, k = saverCall("getKey", ch)
		list[i] = table.concat({'{"index":', i, ',"name":', jstr(ch.Name or ("#" .. i)), ',"key":', jstr(ok and k or ""), ',"downloaded":', tostring(isDownloaded(ch)), ',"downloading":', tostring(isDownloading(ch)), "}"})
	end
	local m = item.manga
	return table.concat({'{"id":', id, ',"name":', jstr(m.Name), ',"source":', jstr(m.ParserID), ',"link":', jstr(type(m.BrowserLink) == "string" and m.BrowserLink or ""), ',"description":', jstr(item.description), ',"chapters":[', table.concat(list, ","), "]}"})
end

local function mangaDetail(c, id, item, refresh)
	if item.chapters and not refresh then
		return respond(c, buildResponse(200, "application/json", catalogMangaJSON(id, item)))
	end
	parserWait(
		c,
		function(T)
			ParserManager.getChaptersAsync(item.manga, T, true)
		end,
		function(T)
			local chapters = {}
			for _, ch in ipairs(T) do
				if type(ch) == "table" and ch.Link then
					ch.Manga = ch.Manga or item.manga
					chapters[#chapters + 1] = ch
				end
			end
			item.chapters, item.pages = chapters, {}
			item.description = type(T.Description) == "string" and T.Description or nil
			return buildResponse(200, "application/json", catalogMangaJSON(id, item))
		end
	)
end

---Page list of a catalog chapter (prepareChapter), memoised per manga item.
---cb(pages) returns a response string, or nil after starting a new wait.
local function withPages(c, item, i, cb)
	local function deliver(pages)
		local r = cb(pages)
		if r then
			respond(c, r)
		end
	end
	if item.pages[i] then
		return deliver(item.pages[i])
	end
	parserWait(
		c,
		function(T)
			ParserManager.prepareChapter(item.chapters[i], T, true)
		end,
		function(T)
			local pages = {}
			for _, p in ipairs(T) do
				pages[#pages + 1] = p
			end
			if #pages > 0 then
				item.pages[i] = pages
			end
			return cb(pages)
		end
	)
end

---Proxies one remote image. `link` is a string, a {Link, Header1.., Cookie} table, or a
---function(T) that starts a ParserManager task leaving the link fields in T.
---At most MAX_PROXIES downloads are in flight; the others wait for a free slot.
local function proxyImage(c, link)
	local job = {r = {}}
	local function release()
		if job.slot then
			proxySlots[job.slot] = nil
			if job.path and doesFileExist(job.path) then
				pcall(deleteFile, job.path)
			end
			job.slot = nil
		end
	end
	local function startDownload(target)
		if type(target) == "table" then
			if type(target.Link) ~= "string" or target.Link == "" then
				return jsonResponse(502, false, nil, "no image link")
			end
			target = {Link = target.Link, Header1 = target.Header1, Header2 = target.Header2, Header3 = target.Header3, Header4 = target.Header4, Cookie = target.Cookie, HttpMethod = target.HttpMethod, PostData = target.PostData, ContentType = target.ContentType}
		elseif type(target) ~= "string" or target == "" then
			return jsonResponse(404, false, nil, "no image")
		end
		job.path = TEMP_PATH .. "web_proxy_" .. job.slot .. ".image"
		if doesFileExist(job.path) then
			pcall(deleteFile, job.path)
		end
		if not Threads.addTask(job, {Type = "FileDownload", Link = target, Path = job.path}) then
			return jsonResponse(500, false, nil, "cannot queue download")
		end
		job.state = "download"
	end
	waitFor(
		c,
		function()
			if not job.state then
				for s = 1, MAX_PROXIES do
					if not proxySlots[s] then
						job.slot = s
						break
					end
				end
				if not job.slot then
					return nil
				end
				proxySlots[job.slot] = true
				if doesDirExist and createDirectory and not doesDirExist(TEMP_PATH) then
					pcall(createDirectory, TEMP_PATH)
				end
				if type(link) == "function" then
					job.state = "resolve"
					link(job.r)
					return nil
				end
				return startDownload(link)
			elseif job.state == "resolve" then
				if job.r.Done then
					return startDownload(job.r)
				elseif not ParserManager.check(job.r) then
					return jsonResponse(502, false, nil, "page link failed")
				end
			elseif job.state == "download" and not Threads.check(job) then
				job.state = "done"
				local data = readWhole(job.path, MAX_PROXY_FILE)
				release()
				if not data then
					return jsonResponse(502, false, nil, "download failed")
				end
				return buildResponse(200, imageType(data), data)
			end
		end,
		function()
			if job.state == "resolve" and not job.r.Done then
				pcall(ParserManager.remove, job.r)
			elseif job.state == "download" then
				pcall(Threads.remove, job)
			end
			release()
		end
	)
end

local function handleCatalog(c, req)
	if not (ParserManager and Threads and GetParserByID) then
		return apiError(c, 500, "catalogs unavailable")
	end
	local path, m = req.path, req.method
	if path == "/api/catalogs" or path == "/api/catalog/list" then
		if m ~= "GET" then
			return apiError(c, 405, "method not allowed")
		end
		if path == "/api/catalogs" then
			if CatalogStatus then
				pcall(CatalogStatus.checkAll)
			end
			return respond(c, buildResponse(200, "application/json", catalogsJSON()))
		end
		return listCatalog(c, req)
	end
	local id, tail = path:match("^/api/catalog/manga/(%d+)(.*)$")
	id = tonumber(id)
	local item = id and catalogItems[id]
	if not item then
		return apiError(c, 404, "manga not found")
	end
	if tail == "/cover" or tail == "" then
		if m ~= "GET" then
			return apiError(c, 405, "method not allowed")
		end
		if tail == "" then
			return mangaDetail(c, id, item, req.query.refresh == "1")
		end
		return proxyImage(c, item.manga.ImageLink)
	end
	local n, sub = tail:match("^/chapter/(%d+)(.*)$")
	n = tonumber(n)
	local ch = n and item.chapters and item.chapters[n]
	if not ch then
		return apiError(c, 404, "chapter not found")
	end
	if sub == "/download" then
		if m ~= "POST" then
			return apiError(c, 405, "method not allowed")
		end
		-- Like details.lua: register the manga and its chapters so the app lists the download
		if Cache and Cache.addManga then
			pcall(Cache.addManga, item.manga, item.chapters)
		end
		-- The app only lists downloads of mangas it knows: put it in History (like details.lua does)
		-- and in the Library, so the chapters show up in Noboru and in the web Library tab.
		if Cache and Cache.makeHistory then
			pcall(Cache.makeHistory, item.manga)
		end
		if Database and Database.addManga then
			pcall(Database.addManga, item.manga)
		end
		if isDownloaded(ch) then
			return apiError(c, 409, "already downloaded")
		end
		if not isDownloading(ch) then
			local ok, err = saverCall("downloadChapter", ch)
			if not ok then
				return apiError(c, 500, tostring(err or "download unavailable"))
			end
		end
		trackDownload(item.manga, ch)
		return apiOk(c, 202)
	elseif m ~= "GET" then
		return apiError(c, 405, "method not allowed")
	elseif sub == "/pages" then
		return withPages(c, item, n, function(pages)
			return buildResponse(200, "application/json", '{"ok":true,"pages":' .. #pages .. "}")
		end)
	end
	local p = tonumber(sub:match("^/page/(%d+)$") or "")
	if not p then
		return apiError(c, 404, "not found")
	end
	local parserID = item.manga.ParserID
	return withPages(c, item, n, function(pages)
		local page = pages[p]
		if not page then
			return jsonResponse(404, false, nil, "page not found")
		end
		proxyImage(c, function(T)
			ParserManager.getPageImage(parserID, page, T)
		end)
	end)
end

WebServer._handleCatalog = handleCatalog
WebServer._setClock = function(f)
	now = f
end

local function handleHead(c, head, leftover)
	local req = parseHead(head)
	if not req then
		return respond(c, buildResponse(400, "text/plain", "Bad Request"))
	end
	if req.path:find("^/api/manga/") then
		return handleManga(c, req, leftover)
	elseif req.path == "/api/catalogs" or req.path:find("^/api/catalog/") then
		return WebServer._handleCatalog(c, req)
	elseif req.path == "/api/downloads" then
		if req.method ~= "GET" then
			return respond(c, jsonResponse(405, false, nil, "method not allowed"))
		end
		return respond(c, buildResponse(200, "application/json", downloadsJSON()))
	elseif req.path == "/api/downloads/cancel" then
		if req.method ~= "POST" then
			return respond(c, jsonResponse(405, false, nil, "method not allowed"))
		end
		if cancelDownload(req.query.id or "") then
			return respond(c, jsonResponse(200, true))
		end
		return respond(c, jsonResponse(404, false, nil, "download not found"))
	elseif req.method == "GET" then
		return handleGet(c, req)
	elseif req.path == "/upload" then
		if req.method ~= "POST" then
			return respond(c, buildResponse(405, "text/plain", "Method Not Allowed"))
		end
		return startUpload(c, req, leftover)
	end
	return respond(c, buildResponse(404, "text/plain", "Not Found"))
end

local function closeConnection(i)
	local c = connections[i]
	if c.cancel then
		pcall(c.cancel)
		c.cancel, c.poll = nil, nil
	end
	abortUpload(c)
	closeSocket(c.sock)
	table.remove(connections, i)
end

---Reads at most `budget` bytes. Returns bytes consumed and whether the connection must be closed
local function readFrom(c, budget)
	local ok, data = sockCall(Socket.receive, c.sock, math.min(RECV_CHUNK, budget))
	if not ok then
		return 0, true
	end
	if type(data) ~= "string" or data == "" then
		return 0, false
	end
	c.lastActive = now()
	if c.state == "head" then
		c.buf = c.buf .. data
		local s, e = c.buf:find("\r\n\r\n", 1, true)
		if s then
			local head, leftover = bsub(c.buf, 1, s - 1), bsub(c.buf, e + 1)
			c.buf = ""
			handleHead(c, head, leftover)
		elseif #c.buf > MAX_HEAD_SIZE then
			respond(c, buildResponse(431, "text/plain", "Header Too Large"))
		end
	elseif c.state == "body" then
		writeBody(c, data)
	end
	return #data, false
end

---Sends one chunk. Returns true when everything has been sent
local function sendTo(c)
	local chunk = bsub(c.out, c.outPos, c.outPos + SEND_CHUNK - 1)
	local ok, sent = sockCall(Socket.send, c.sock, chunk)
	if not ok then
		return true
	end
	-- ASSUMPTION: a numeric result is bytes sent; anything else means the whole chunk went out
	if type(sent) == "number" then
		if sent < 0 then
			return true
		end
		if sent < #chunk then
			c.outPos = c.outPos + sent
			if sent > 0 then
				c.lastActive = now()
			end
			return false
		end
	end
	c.outPos = c.outPos + #chunk
	c.lastActive = now()
	return c.outPos > #c.out
end

local function acceptNew()
	if #connections < MAX_CONNECTIONS then
		local ok, client = sockCall(Socket.accept, server)
		-- ASSUMPTION: nil / 0 / negative / false means "no pending connection"
		if not ok or not isSocketHandle(client) then
			return
		end
		connections[#connections + 1] = {
			sock = client,
			state = "head",
			buf = "",
			lastActive = now()
		}
	end
end

---@param newPort number|nil
---@return boolean ok
---@return string|nil err
function WebServer.start(newPort)
	if server then
		return true
	end
	if not Socket then
		return false, "Socket module not available"
	end
	port = tonumber(newPort) or DEFAULT_PORT
	if Threads and Threads.holdNetwork then
		Threads.holdNetwork("web", true)
	end
	-- ASSUMPTION: the engine may want the protocol as a 2nd argument (TCP_SOCKET in original lpp-vita).
	-- Try the known call shapes and keep a trace of what each one returned for diagnostics.
	local function bad(okv, v)
		return not okv or not isSocketHandle(v)
	end
	local trace = {}
	-- Verified on device: the engine requires the protocol as 2nd argument (TCP_SOCKET = 6).
	local attempts = {{port, type(TCP_SOCKET) == "number" and TCP_SOCKET or 6}}
	local ok, s
	for i = 1, #attempts do
		local a = attempts[i]
		ok, s = sockCall(Socket.createServerSocket, a[1], a[2])
		trace[#trace + 1] = "(" .. tostring(a[1]) .. "," .. tostring(a[2]) .. ")->" .. tostring(ok) .. ":" .. type(s) .. ":" .. tostring(s)
		if not bad(ok, s) then
			break
		end
	end
	if bad(ok, s) then
		if Threads and Threads.holdNetwork then
			Threads.holdNetwork("web", false)
		end
		local msg = "cannot create server socket " .. table.concat(trace, " ")
		lastError = msg
		writeErrorLog(msg)
		return false, msg
	end
	server = s
	connections = {}
	idleFrames = 0
	lastError = nil
	return true
end

function WebServer.stop()
	for i = #connections, 1, -1 do
		closeConnection(i)
	end
	if server then
		closeSocket(server)
		server = nil
	end
	connections = {}
	reservedNames = {}
	if Threads and Threads.holdNetwork then
		Threads.holdNetwork("web", false)
	end
end

---@return boolean
function WebServer.isRunning()
	return server ~= nil
end

---@return string|nil
function WebServer.getURL()
	if not server then
		return nil
	end
	return "http://" .. (WebServer.getIP() or "0.0.0.0") .. ":" .. port
end

---Cached Network.getIPAddress (safe to call from draw code every frame)
---@return string|nil
function WebServer.getIP()
	local t = now()
	if t - cachedIPTime > IP_CACHE_SECONDS or t < cachedIPTime then
		cachedIPTime = t
		local ok, ip = pcall(Network.getIPAddress)
		cachedIP = (ok and type(ip) == "string" and ip ~= "") and ip or nil
	end
	return cachedIP
end

---@return number
function WebServer.getPort()
	return port
end

---Snapshot for the settings status row
---@return table {connections, uploadName, uploadDone, uploadTotal, lastImport, lastError}
function WebServer.getStats()
	local stats = {connections = #connections, lastImport = lastImport, lastError = lastError}
	for _, c in ipairs(connections) do
		if c.state == "body" and c.name and c.total then
			stats.uploadName = c.name
			stats.uploadTotal = c.total
			stats.uploadDone = c.total - (c.remaining or 0)
			break
		end
	end
	return stats
end

---Call once per frame. Never reads more than FRAME_READ_BUDGET bytes in total
function WebServer.update()
	if not server then
		return
	end
	if #connections == 0 then
		idleFrames = idleFrames + 1
		if idleFrames < IDLE_POLL_FRAMES then
			return
		end
	end
	idleFrames = 0
	acceptNew()
	local budget = FRAME_READ_BUDGET
	local t = now()
	local i = 1
	while i <= #connections do
		local c = connections[i]
		local drop = false
		if c.state == "head" or c.state == "body" then
			if budget > 0 then
				local used
				used, drop = readFrom(c, budget)
				budget = budget - used
			end
		end
		if c.state == "wait" then
			drop = WebServer._pollWait(c, t)
		end
		if not drop and c.state == "send" then
			drop = sendTo(c)
		end
		if not drop and c.state ~= "wait" and t - c.lastActive > IDLE_TIMEOUT then
			drop = true
		end
		if drop then
			closeConnection(i)
		else
			i = i + 1
		end
	end
end

-- Exposed for spec tests
WebServer._parseHead = parseHead
WebServer._sanitizeName = sanitizeName
WebServer._urlDecode = urlDecode
WebServer._jsonName = jsonName

---Used by settings.lua to log start failures raised outside WebServer.start
WebServer.writeErrorLog = writeErrorLog
