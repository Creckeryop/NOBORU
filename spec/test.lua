---@param name string
---@param foo function
---Checks `foo` function for working
local function test(name, foo)
	_Gcopy = {}
	for k, v in pairs(_G) do
		_Gcopy[k] = v
	end
	local oldprint = print
	print = function(text)
		oldprint("[log] " .. name .. ": " .. text)
	end
	xpcall(
		function()
			foo()
			oldprint("\27[32m[success] " .. name .. "\27[00m")
		end,
		function(msg)
			oldprint("\27[31m[fail] " .. name .. ": " .. msg:match(":%d+: (.*)") .. "\27[00m")
		end
	)
	for k, _ in pairs(_G) do
		if _Gcopy[k] == nil then
			_G[k] = nil
		else
			_G[k] = _Gcopy[k]
		end
	end
end

test(
	"Language test",
	function()
		local success = true
		System = {
			getLanguage = function()
				return "Russian"
			end
		}
		dofile("../source/assets/libs/language.lua")
		Language.Default = nil
		local tabs = {}
		for name, Lang in pairs(Language) do
			for var, Cat in pairs(Lang) do
				if tabs[var] and type(tabs[var]) ~= type(Cat) then
					print("Conflict types of variable" .. name .. "." .. var .. " with AnotherLanguage." .. var)
					success = false
				end
				if type(Cat) == "table" then
					tabs[var] = tabs[var] or {}
					for k, _ in pairs(Cat) do
						tabs[var][k] = true
					end
				else
					tabs[var] = true
				end
			end
		end
		for name, Lang in pairs(Language) do
			for var, Cat in pairs(tabs) do
				if Lang[var] == nil then
					print(name .. " " .. var .. " not found!")
					success = false
				end
				if type(Lang[var]) == "table" then
					for k, _ in pairs(Cat) do
						if Lang[var][k] == nil then
							print(name .. "." .. var .. "." .. k .. " not found!")
							success = false
						end
					end
				end
			end
		end
		if not success then
			error("Watch log to see conflicts")
		end
	end
)

test(
	"Settings-Language test",
	function()
		local success = true
		System = {
			getLanguage = function()
				return "Russian"
			end
		}
		dofile("../source/assets/libs/utils.lua")
		dofile("../source/assets/libs/language.lua")
		dofile("../source/assets/libs/settings.lua")
		Language.Default = nil
		local list = Settings.list()
		for name, Lang in pairs(Language) do
			for _, v in pairs(list) do
				if (type(v) == "table") then
					for _, sub_v in pairs(v) do
						if Lang.SETTINGS[sub_v] == nil then
							print("Setting '" .. sub_v .. "' is not translated to " .. name .. "")
							success = false
						end
					end
				elseif Lang.SETTINGS[v] == nil then
					print("Setting '" .. v .. "' is not translated to " .. name .. "")
					success = false
				end
			end
		end
		if not success then
			error("Watch log to see conflicts")
		end
	end
)

function scandir(directory)
	local i, t, popen = 0, {}, io.popen
	local pfile
	pfile = popen('ls -a "' .. directory .. '"')
	for filename in pfile:lines() do
		i = i + 1
		t[i] = filename
	end
	pfile:close()
	return t
end

function lines_from(file)
	local lines = {}
	for line in io.lines(file) do
		lines[#lines + 1] = line
	end
	return table.concat(lines, "\n")
end

test(
	"All-files Language test",
	function()
		local success = true
		System = {
			getLanguage = function()
				return "Russian"
			end
		}
		dofile("../source/assets/libs/language.lua")
		dofile("../source/assets/libs/settings.lua")
		Language.Default = nil
		local files = scandir("../source/assets/libs/")
		local blacklist = {"language.lua", ".", ".."}
		for i = 1, #blacklist do
			local b = blacklist[i]
			for j = 1, #files do
				if files[j] == b then
					table.remove(files, j)
					break
				end
			end
		end
		for i = 1, #files do
			local file = files[i]
			local content = lines_from("../source/assets/libs/" .. file)
			local a = 0
			for k in content:gmatch("(Language%[%s-Settings.Language%s-%][%.A-Za-z_]+)") do
				for lang, _ in pairs(Language) do
					local has = pcall(load("return " .. k:gsub("Settings%.Language", '"' .. lang .. '"') .. "~=nil"))
					if not has then
						print("\27[31m" .. k .. " for " .. lang .. " not found!\27[00m")
						success = false
					end
				end
			end
		end
		if not success then
			error("Watch log to see conflicts")
		end
	end
)

test(
	"Utils checking",
	function()
		local success = true
		System = {}
		dofile("../source/assets/libs/utils.lua")
		print("Checking table.next")
		if table.next("a", {"a", "b", "c"}) ~= "b" then
			error('error table.next("a", {"a", "b", "c"})')
			success = false
		end
		if table.next("c", {"a", "b", "c"}) ~= "a" then
			error('error table.next("c", {"a", "b", "c"})')
			success = false
		end
		if table.next("d", {"a", "b", "c"}) ~= "a" then
			error('error table.next("d", {"a", "b", "c"})')
			success = false
		end
		if table.next("d", {}) ~= nil then
			error('error table.next("d", {})')
			success = false
		end
		if table.next(nil, {"p", "r"}) ~= "p" then
			error('error table.next(nil, {"p", "r"})')
			success = false
		end
		if table.next(nil, {nil}) ~= nil then
			error("error table.next(nil, {nil})")
			success = false
		end
		if not success then
			error("Watch log to see conflicts")
		end
	end
)

test(
	"WebServer test",
	function()
		-- Stub of the assumed non-blocking lpp-vita Socket API
		local files, imported, held = {}, {}, {}
		local pending, clients = {}, {}
		local function newClient(chunks)
			local c = {inbox = chunks, out = {}, closed = false}
			pending[#pending + 1] = c
			clients[#clients + 1] = c
			return c
		end
		Socket = {
			createServerSocket = function() return {} end,
			accept = function() return table.remove(pending, 1) or 0 end,
			receive = function(c, n)
				local d = c.inbox[1]
				if not d then return "" end
				if #d > n then c.inbox[1] = d:match(".*", n + 1) return string.char(string.byte(d, 1, n)) end
				table.remove(c.inbox, 1)
				return d
			end,
			send = function(c, s) c.out[#c.out + 1] = s return #s end,
			close = function(c) c.closed = true end
		}
		Network = {getIPAddress = function() return "10.0.0.5" end}
		FCREATE, FREAD = 1, 2
		System = {
			openFile = function(p, mode) if mode ~= FREAD or not files[p] then files[p] = {} end return p end,
			writeFile = function(fh, d) table.insert(files[fh], d) end,
			closeFile = function() end,
			deleteFile = function(p) files[p] = nil end,
			doesFileExist = function(p) return files[p] ~= nil end,
			doesDirExist = function() return true end,
			createDirectory = function() end,
			rename = function(a, b) files[b] = files[a] files[a] = nil end,
			getFreeSpace = function() return 1e12 end,
			sizeFile = function(fh) return #table.concat(files[fh]) end,
			readFile = function(fh, n) return table.concat(files[fh]) end
		}
		System.extractFromZip = function(zip, entry, dest) files[dest] = {zip .. ":" .. entry} end
		System.statFile = function() return {directory = false} end
		local mangas = {
			{Name = 'Uno "A"', ParserID = "IMPORTED", Link = "1A2A3", Location = "ux0"},
			{Name = "Dos", ParserID = "Src", Link = "/m/2", Location = "ux0"}
		}
		local saved, covers, deleted, queued = 0, {}, {}, {}
		Database = {
			getMangaList = function() local t = {} for i, m in ipairs(mangas) do t[i] = m end return t end,
			save = function() saved = saved + 1 end,
			removeManga = function(m) for i, x in ipairs(mangas) do if x == m then table.remove(mangas, i) end end end
		}
		Cache = {
			loadChapters = function(m)
				if m.ParserID == "IMPORTED" then
					return {{Name = "Vol 1", Link = "v1", Manga = m}}
				end
				return {{Name = "Ch 1", Link = "c1", Manga = m}, {Name = "Ch 2", Link = "c2", Manga = m}}
			end,
			getBookmark = function(ch) return ch.Link == "c1" and 3 or nil end,
			removeManga = function() end,
			clearBookmarks = function() end
		}
		CustomCovers = {
			setMangaCover = function(m, v) covers[m.Name] = v end,
			hasCustomCover = function(m) return covers[m.Name] ~= nil end
		}
		Downloading = {}
		Threads = {holdNetwork = function(k, on) held[k] = on or nil end}
		local saverKeys = {["IMPORTED1A2A3_v1"] = true, ["Srcm2_c1"] = true}
		ChapterSaver = {
			importManga = function(p) imported[#imported + 1] = p end,
			getKey = function(ch) return (ch.Manga.ParserID .. ch.Manga.Link):gsub("%p", "") .. "_" .. ch.Link:gsub("%p", "") end,
			check = function(ch) return saverKeys[ChapterSaver.getKey(ch)] == true end,
			is_downloading = function() return false end,
			delete = function(ch) local k = ChapterSaver.getKey(ch) saverKeys[k] = nil deleted[#deleted + 1] = k end,
			stop = function() end,
			stopList = function() end,
			downloadChapter = function(ch) queued[#queued + 1] = ChapterSaver.getKey(ch) end,
			getChapter = function(ch)
				if ch.Manga.ParserID == "IMPORTED" then
					return {Done = true, {Extract = "001.jpg", Path = "ux0:data/noboru/import/Uno.cbz"}, {Extract = "002.jpg", Path = "ux0:data/noboru/import/Uno.cbz"}}
				end
				return {Done = true, {Path = "ux0:data/noboru/chapters/Srcm2_c1/1.image"}}
			end
		}
		dofile("../source/assets/libs/webserver.lua")
		local function check(cond, msg) if not cond then error(msg) end end
		local function run() for _ = 1, 50 do WebServer.update() end end
		local function reply(c) return table.concat(c.out) end

		check(WebServer._sanitizeName("../a/b:c.CBZ") == "__a_b_c.CBZ", "sanitize " .. tostring(WebServer._sanitizeName("../a/b:c.CBZ")))
		check(WebServer._sanitizeName("x.txt") == nil, "bad ext accepted")
		check(WebServer._urlDecode("a%20b+c") == "a b c", "urldecode")
		local r = WebServer._parseHead("POST /upload?name=x%2Ecbz HTTP/1.1\r\nContent-Length: 5")
		check(r.method == "POST" and r.path == "/upload" and r.query.name == "x.cbz" and r.headers["content-length"] == "5", "parseHead")

		check(WebServer.start() and WebServer.isRunning() and held.web, "start")
		check(WebServer.getURL() == "http://10.0.0.5:8080", "url")

		local g = newClient({"GET / HTTP/1.1\r\nHost: x\r\n", "\r\n"})
		local n = newClient({"GET /nope HTTP/1.1\r\n\r\n"})
		local body = string.rep("Z", 100000)
		local u = newClient({"POST /upload?name=My%20Book.cbz HTTP/1.1\r\nContent-Length: " .. #body .. "\r\n\r\n" .. ("Z"):rep(10), ("Z"):rep(#body - 10)})
		local u2 = newClient({"POST /upload?name=My%20Book.cbz HTTP/1.1\r\nContent-Length: 3\r\n\r\nabc"})
		local bad = newClient({"POST /upload?name=evil.exe HTTP/1.1\r\nContent-Length: 3\r\n\r\nabc"})
		local cut = newClient({"POST /upload?name=cut.zip HTTP/1.1\r\nContent-Length: 50\r\n\r\nabc"})
		run()
		check(reply(g):find("^HTTP/1.1 200") and reply(g):find("<form"), "index")
		check(reply(n):find("^HTTP/1.1 404"), "404")
		check(reply(u):find('{"ok":true,"name":"My Book.cbz"}', 1, true), "upload reply: " .. reply(u))
		check(table.concat(files["ux0:data/noboru/import/My Book.cbz"]) == body, "upload content")
		check(reply(u2):find('"name":"My Book (1).cbz"', 1, true), "suffix: " .. reply(u2))
		check(reply(bad):find("^HTTP/1.1 400"), "bad ext")
		check(#imported == 2, "importManga calls")
		check(files["ux0:data/noboru/import/cut.zip.part"], "incomplete upload should still be pending")
		local stats = WebServer.getStats()
		check(stats.lastImport == "My Book (1).cbz" or stats.lastImport == "My Book.cbz", "stats lastImport")
		check(stats.uploadName == "cut.zip" and stats.uploadTotal == 50 and stats.uploadDone == 3, "stats upload")

		local cover = string.char(0xFF, 0xD8, 0xFF) .. "jpegdata"
		files["ux0:data/noboru/cache/IMPORTED1A2A3/cover.image"] = {cover}
		local lib = newClient({"GET /api/library HTTP/1.1\r\n\r\n"})
		local st = newClient({"GET /api/status HTTP/1.1\r\n\r\n"})
		local cv = newClient({"GET /cover/IMPORTED1A2A3 HTTP/1.1\r\n\r\n"})
		local cvBad = newClient({"GET /cover/../x HTTP/1.1\r\n\r\n"})
		run()
		check(reply(lib):find('[{"key":"IMPORTED1A2A3","name":"Uno \\"A\\"","source":"IMPORTED","location":"ux0"},', 1, true), "library: " .. reply(lib))
		check(reply(st):find('"library":2', 1, true), "status: " .. reply(st))
		check(reply(cv):find("Content-Type: image/jpeg", 1, true) and reply(cv):find(cover, 1, true), "cover")
		check(reply(cvBad):find("^HTTP/1.1 404"), "cover traversal")

		check(WebServer._jsonName('{"x":1, "name" : "A \\"b\\" \\u00e9\\n"}') == 'A "b" \195\169\n', "jsonName")
		check(WebServer._jsonName('{"name":5}') == nil, "jsonName number")

		files["ux0:data/noboru/chapters/Srcm2_c1/1.image"] = {string.char(0x89, 0x50) .. "png"}
		files["ux0:data/noboru/import/Uno.cbz"] = {"zip"}
		local det = newClient({"GET /api/manga/Srcm2 HTTP/1.1\r\n\r\n"})
		local detI = newClient({"GET /api/manga/IMPORTED1A2A3 HTTP/1.1\r\n\r\n"})
		local miss = newClient({"GET /api/manga/nope HTTP/1.1\r\n\r\n"})
		local pages = newClient({"GET /api/manga/IMPORTED1A2A3/chapter/1/pages HTTP/1.1\r\n\r\n"})
		local pz = newClient({"GET /api/manga/IMPORTED1A2A3/chapter/1/page/2 HTTP/1.1\r\n\r\n"})
		local pf = newClient({"GET /api/manga/Srcm2/chapter/1/page/1 HTTP/1.1\r\n\r\n"})
		local p404 = newClient({"GET /api/manga/Srcm2/chapter/2/page/1 HTTP/1.1\r\n\r\n"})
		local json = '{"name":"Nuevo \\"T\\""}'
		-- body split across two receives, the first part arriving with the head
		local ren = newClient({"PATCH /api/manga/Srcm2 HTTP/1.1\r\nContent-Length: " .. #json .. "\r\n\r\n" .. json:match("^(..........)"), json:match("^..........(.*)$")})
		local renBad = newClient({"PATCH /api/manga/Srcm2 HTTP/1.1\r\nContent-Length: 2\r\n\r\n{}"})
		local img = string.char(0xFF, 0xD8, 0xFF) .. string.rep("\0\255", 30000)
		local cvPut = newClient({"PUT /api/manga/Srcm2/cover HTTP/1.1\r\nContent-Length: " .. #img .. "\r\n\r\n", img})
		local cvBadPut = newClient({"PUT /api/manga/Srcm2/cover HTTP/1.1\r\nContent-Length: 3\r\n\r\nabc"})
		local dl = newClient({"POST /api/manga/Srcm2/chapter/2/download HTTP/1.1\r\nContent-Length: 0\r\n\r\n"})
		local dlI = newClient({"POST /api/manga/IMPORTED1A2A3/chapter/1/download HTTP/1.1\r\n\r\n"})
		local m405 = newClient({"PUT /api/manga/Srcm2 HTTP/1.1\r\n\r\n"})
		run()
		check(reply(det):find('"name":"Dos"', 1, true) and reply(det):find('{"index":1,"name":"Ch 1","key":"Srcm2_c1","downloaded":true,"downloading":false,"bookmark":3}', 1, true) and reply(det):find('"index":2,"name":"Ch 2","key":"Srcm2_c2","downloaded":false', 1, true), "detail: " .. reply(det))
		check(reply(detI):find('"imported":true,"importFile":"Uno.cbz"', 1, true), "detail imported: " .. reply(detI))
		check(reply(miss):find("^HTTP/1.1 404"), "missing manga")
		check(reply(pages):find('"pages":2', 1, true), "pages: " .. reply(pages))
		check(reply(pz):find("ux0:data/noboru/import/Uno.cbz:002.jpg", 1, true) and not files["ux0:data/noboru/temp/web_page.image"], "zip page: " .. reply(pz))
		check(reply(pf):find("Content-Type: image/png", 1, true), "file page")
		check(reply(p404):find("^HTTP/1.1 404"), "page of missing chapter")
		check(reply(ren):find('"name":"Nuevo \\"T\\""', 1, true) and mangas[2].Name == 'Nuevo "T"' and saved > 0, "rename: " .. reply(ren))
		check(reply(renBad):find("^HTTP/1.1 400"), "rename bad")
		check(reply(cvPut):find("^HTTP/1.1 200") and table.concat(files["ux0:data/noboru/cache/Srcm2/custom_cover.image"]) == img and covers['Nuevo "T"'], "cover put: " .. reply(cvPut))
		check(reply(cvBadPut):find("^HTTP/1.1 400"), "cover bad")
		check(reply(dl):find("^HTTP/1.1 202") and queued[1] == "Srcm2_c2", "download: " .. reply(dl))
		check(reply(dlI):find("^HTTP/1.1 400"), "download imported")
		check(reply(m405):find("^HTTP/1.1 405"), "405")
		local cv2 = newClient({"GET /cover/Srcm2 HTTP/1.1\r\n\r\n"})
		local delCh = newClient({"DELETE /api/manga/Srcm2/chapter/1 HTTP/1.1\r\n\r\n"})
		local delI = newClient({"DELETE /api/manga/IMPORTED1A2A3?files=1 HTTP/1.1\r\n\r\n"})
		run()
		check(reply(cv2):find(img, 1, true), "custom cover served")
		check(reply(delCh):find("^HTTP/1.1 200") and deleted[1] == "Srcm2_c1", "delete chapter")
		check(reply(delI):find('"fileRemoved":true', 1, true) and not files["ux0:data/noboru/import/Uno.cbz"] and #mangas == 1 and deleted[2] == "IMPORTED1A2A3_v1", "delete manga: " .. reply(delI))

		-- Catalogs: stubbed ParserManager/Threads whose tasks finish only when the test says so
		local clock = 0
		WebServer._setClock(function() return clock end)
		local pmTasks, dlTasks, removed = {}, {}, 0
		local parser = {ID = "PILL", Name = "Pill", Lang = "ENG", Link = "https://pill", getPopularManga = true, searchManga = true}
		local statusChecks = 0
		CatalogStatus = {checkAll = function() statusChecks = statusChecks + 1 end, get = function(id) return {state = id == "PILL" and "online" or "checking"} end}
		GetParserList = function() return {parser, {ID = "FOX", Name = "Fox", Lang = "ENG", NSFW = true, getLatestManga = true}} end
		GetParserByID = function(id) return id == "PILL" and parser or nil end
		ParserManager = {
			getMangaListAsync = function(mode, p, page, T, q) pmTasks[#pmTasks + 1] = {T = T, fill = function()
				if q == "boom" then return end
				T[1] = {Name = mode .. " " .. page .. " " .. tostring(q), Link = "m1", ImageLink = "https://img/c1.jpg", ParserID = "PILL"}
				T[2] = {Name = "Two", Link = "m2", ImageLink = "", ParserID = "PILL"}
				T.NoPages = true
			end} end,
			getChaptersAsync = function(manga, T) pmTasks[#pmTasks + 1] = {T = T, fill = function()
				T[1] = {Name = "Ch 2", Link = "c2", Manga = manga}
				T[2] = {Name = "Ch 1", Link = "c1", Manga = manga}
			end} end,
			prepareChapter = function(ch, T) pmTasks[#pmTasks + 1] = {T = T, fill = function()
				T[1] = {Link = "p1"} T[2] = {Link = "p2"}
			end} end,
			getPageImage = function(id, page, T) pmTasks[#pmTasks + 1] = {T = T, fill = function()
				T.Link = "https://img/" .. page.Link .. ".png" T.Header1 = "Referer: https://pill"
			end} end,
			check = function(T) for _, t in ipairs(pmTasks) do if t.T == T then return true end end return false end,
			remove = function(T) for i, t in ipairs(pmTasks) do if t.T == T then table.remove(pmTasks, i) removed = removed + 1 end end end
		}
		local function finishParser() while pmTasks[1] do local t = table.remove(pmTasks, 1) t.fill() t.T.Done = true end end
		Threads.addTask = function(key, t) dlTasks[#dlTasks + 1] = {key = key, t = t} return true end
		Threads.check = function(key) for _, d in ipairs(dlTasks) do if d.key == key then return true end end return false end
		Threads.remove = function(key) for i, d in ipairs(dlTasks) do if d.key == key then table.remove(dlTasks, i) removed = removed + 1 end end end
		local served = {}
		local function finishDownloads()
			while dlTasks[1] do
				local d = table.remove(dlTasks, 1)
				local link = type(d.t.Link) == "table" and d.t.Link.Link or d.t.Link
				served[#served + 1] = d.t.Link
				files[d.t.Path] = {string.char(0x89, 0x50) .. link}
			end
		end
		local cats = newClient({"GET /api/catalogs HTTP/1.1\r\n\r\n"})
		local list = newClient({"GET /api/catalog/list?id=PILL&mode=popular&page=2 HTTP/1.1\r\n\r\n"})
		local badMode = newClient({"GET /api/catalog/list?id=PILL&mode=latest HTTP/1.1\r\n\r\n"})
		local noCat = newClient({"GET /api/catalog/list?id=NOPE&mode=popular HTTP/1.1\r\n\r\n"})
		run()
		check(reply(cats):find('{"id":"PILL","name":"Pill","lang":"ENG","nsfw":false,"link":"https://pill","modes":["popular","search"],"status":"online"}', 1, true) and reply(cats):find('"nsfw":true', 1, true) and reply(cats):find('"modes":["latest"]', 1, true), "catalogs: " .. reply(cats))
		check(reply(cats):find('"status":"checking"', 1, true) and statusChecks == 1, "catalogs status")
		check(reply(list) == "", "list must wait for the parser")
		check(reply(badMode):find("^HTTP/1.1 400") and reply(noCat):find("^HTTP/1.1 404"), "list errors")
		clock = 30
		run()
		check(reply(list) == "" and not list.closed, "waiting connection must not hit the idle timeout")
		finishParser()
		run()
		check(reply(list):find('{"items":[{"id":1,"name":"Popular 2 "},{"id":2,"name":"Two"}],"noPages":true}', 1, true), "list: " .. reply(list))

		local det2 = newClient({"GET /api/catalog/manga/1 HTTP/1.1\r\n\r\n"})
		local cvr = newClient({"GET /api/catalog/manga/1/cover HTTP/1.1\r\n\r\n"})
		local cvNone = newClient({"GET /api/catalog/manga/2/cover HTTP/1.1\r\n\r\n"})
		local det404 = newClient({"GET /api/catalog/manga/99 HTTP/1.1\r\n\r\n"})
		run()
		check(reply(cvNone):find("^HTTP/1.1 404") and reply(det404):find("^HTTP/1.1 404"), "cover without link / unknown id")
		check(#dlTasks == 1 and dlTasks[1].t.Type == "FileDownload" and dlTasks[1].t.Path == "ux0:data/noboru/temp/web_proxy_1.image", "cover download queued")
		finishParser() finishDownloads()
		run()
		check(reply(cvr):find("Content-Type: image/png", 1, true) and reply(cvr):find("https://img/c1.jpg", 1, true) and not files["ux0:data/noboru/temp/web_proxy_1.image"], "cover proxied: " .. reply(cvr))
		check(reply(det2):find('"chapters":[{"index":1,"name":"Ch 2","key":"PILLm1_c2","downloaded":false,"downloading":false},{"index":2,"name":"Ch 1"', 1, true), "catalog detail: " .. reply(det2))

		local pg = newClient({"GET /api/catalog/manga/1/chapter/2/pages HTTP/1.1\r\n\r\n"})
		local im = newClient({"GET /api/catalog/manga/1/chapter/2/page/2 HTTP/1.1\r\n\r\n"})
		local im404 = newClient({"GET /api/catalog/manga/1/chapter/9/page/1 HTTP/1.1\r\n\r\n"})
		run()
		check(reply(im404):find("^HTTP/1.1 404"), "missing catalog chapter")
		finishParser() run() -- page lists, then the page link of the image request
		finishParser() run()
		check(reply(pg):find('"pages":2', 1, true), "catalog pages: " .. reply(pg))
		finishDownloads() run()
		check(reply(im):find("https://img/p2.png", 1, true) and type(served[#served]) == "table" and served[#served].Header1 == "Referer: https://pill", "page proxied with headers: " .. reply(im))

		-- Proxy concurrency: only two downloads in flight, the third waits for a slot
		local a = newClient({"GET /api/catalog/manga/1/cover HTTP/1.1\r\n\r\n"})
		local b = newClient({"GET /api/catalog/manga/1/cover HTTP/1.1\r\n\r\n"})
		local c3 = newClient({"GET /api/catalog/manga/1/cover HTTP/1.1\r\n\r\n"})
		run()
		check(#dlTasks == 2, "proxy limit: " .. #dlTasks)
		finishDownloads() run()
		check(reply(a):find("^HTTP/1.1 200") and reply(b):find("^HTTP/1.1 200") and #dlTasks == 1, "third proxy started")
		finishDownloads() run()
		check(reply(c3):find("^HTTP/1.1 200"), "third proxy served")

		-- Timeout: 504 after 60 s and the work is cancelled
		local slow = newClient({"GET /api/catalog/list?id=PILL&mode=search&q=boom HTTP/1.1\r\n\r\n"})
		local slowImg = newClient({"GET /api/catalog/manga/1/cover HTTP/1.1\r\n\r\n"})
		run()
		check(#pmTasks == 1 and #dlTasks == 1, "slow tasks queued")
		clock = clock + 61
		run()
		check(reply(slow):find("^HTTP/1.1 504") and reply(slowImg):find("^HTTP/1.1 504") and #pmTasks == 0 and #dlTasks == 0, "timeout: " .. reply(slow))
		local empty = newClient({"GET /api/catalog/list?id=PILL&mode=search&q=%20 HTTP/1.1\r\n\r\n"})
		local srch = newClient({"GET /api/catalog/list?id=PILL&mode=search&q=one%20piece HTTP/1.1\r\n\r\n"})
		run() finishParser() run()
		check(reply(empty):find("^HTTP/1.1 400") and reply(srch):find('"name":"Search 1 one piece"', 1, true), "search: " .. reply(srch))

		local added, historyAdd, libAdd
		Cache.addManga = function(m, chs) added = {m, chs} end
		Cache.makeHistory = function(m) historyAdd = m end
		Database.addManga = function(m) libAdd = m end
		local cdl = newClient({"POST /api/catalog/manga/1/chapter/2/download HTTP/1.1\r\nContent-Length: 0\r\n\r\n"})
		local cdlGet = newClient({"GET /api/catalog/manga/1/chapter/2/download HTTP/1.1\r\n\r\n"})
		run()
		check(reply(cdl):find("^HTTP/1.1 202") and queued[#queued] == "PILLm1_c1" and added and added[1].Link == "m1" and #added[2] == 2, "catalog native download: " .. reply(cdl))
		check(reply(cdlGet):find("^HTTP/1.1 405"), "download needs POST")
		check(historyAdd == added[1] and libAdd == added[1], "catalog download adds manga to history and library")

		-- Downloads panel: the queued chapter shows with progress, can be cancelled, then lands in "recent"
		local dlList = {{Type = "Download", MangaName = added[1].Name, ChapterName = added[2][2].Name, page = 3, page_count = 10}}
		local stopped
		ChapterSaver.getDownloadingList = function() return dlList end
		ChapterSaver.stopByListItem = function(item) stopped = item end
		local dl1 = newClient({"GET /api/downloads HTTP/1.1\r\n\r\n"})
		run()
		check(reply(dl1):find('"running":true,"page":3,"pages":10', 1, true), "downloads active: " .. reply(dl1))
		local id = WebServer._urlDecode((reply(dl1):match('"id":"([^"]*)"') or ""):gsub("\\u001f", "%%1F"))
		local cancel = newClient({"POST /api/downloads/cancel?id=" .. id:gsub("[^%w]", function(ch) return string.format("%%%02X", ch:byte()) end) .. " HTTP/1.1\r\nContent-Length: 0\r\n\r\n"})
		local cancelBad = newClient({"POST /api/downloads/cancel?id=nope HTTP/1.1\r\nContent-Length: 0\r\n\r\n"})
		run()
		check(reply(cancel):find("^HTTP/1.1 200") and stopped == dlList[1], "cancel: " .. reply(cancel))
		check(reply(cancelBad):find("^HTTP/1.1 404"), "cancel unknown")
		dlList = {}
		local dl2 = newClient({"GET /api/downloads HTTP/1.1\r\n\r\n"})
		run()
		check(reply(dl2):find('"active":[]', 1, true) and reply(dl2):find('"recent":[{', 1, true), "downloads recent: " .. reply(dl2))

		WebServer.stop()
		check(not WebServer.isRunning() and not held.web, "stop")
		check(WebServer.getStats().connections == 0, "stats after stop")
		for _, c in ipairs(clients) do check(c.closed, "connection not closed") end
		for p in pairs(files) do check(not p:find("%.part$"), "leftover part " .. p) end
	end
)

test(
	"CatalogStatus test",
	function()
		local t, tasks, wifi, adds = 0, {}, true, 0
		Timer = {new = function() return {} end, getTime = function() return t end}
		Network = {isWifiEnabled = function() return wifi end}
		Threads = {
			netActionUnSafe = function(f) return f() end,
			addTask = function(k, task) adds = adds + 1 tasks[k] = task return true end,
			check = function(k) return tasks[k] ~= nil end
		}
		local parsers = {{ID = "A", Link = "https://a"}, {ID = "B", Link = "https://b"}, {ID = "C", Link = "https://c"}}
		GetParserList = function() return parsers end
		dofile("../source/assets/libs/catalogstatus.lua")
		local function check(c, m) if not c then error(m) end end
		check(CatalogStatus.get("A").state == "unknown", "unknown")
		CatalogStatus.checkAll()
		check(adds == 3 and CatalogStatus.get("A").state == "checking", "checking")
		CatalogStatus.checkAll()
		check(adds == 3, "no duplicate requests")
		local function done(k, body, http) local task = tasks[k] task.Table[task.Index] = body task.Table.HttpStatus = http tasks[k] = nil end
		done("CATALOG_STATUS_A", "<html>", 200)
		done("CATALOG_STATUS_B", "", 200)
		done("CATALOG_STATUS_C", "nope", 503)
		check(CatalogStatus.get("A").state == "online" and CatalogStatus.get("A").http == 200, "online")
		check(CatalogStatus.get("B").state == "offline" and CatalogStatus.get("C").state == "offline", "offline")
		t = 60000
		CatalogStatus.checkAll()
		check(adds == 3, "cached")
		CatalogStatus.checkAll(true)
		check(adds == 6, "forced recheck")
		for k in pairs(tasks) do done(k, "x", 200) end
		t = 60000 + 5 * 60 * 1000 + 1
		wifi = false
		CatalogStatus.checkAll()
		check(adds == 6 and CatalogStatus.get("A").state == "offline", "wifi off")
	end
)
