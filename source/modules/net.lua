Threads = {}

local logger = create_logger("net")

local IMAGE_CACHE_PATH = "ux0:data/noboru/temp/cache.image"

local orderList = {}
local delayedTasks = {}
local currentTask = nil

local RETRY_DELAYS = {
	[2] = 250,
	[1] = 500
}

MAX_VRAM_MEMORY = 88 * 1024 * 1024
local TRASH = {
	Type = nil,
	Garbadge = nil
}

local bytes = 0
local uniques = {}

local getAsyncResult = System.getAsyncResult
local closeFile = System.closeFile
local deleteFile = System.deleteFile
local openFile = System.openFile
local sizeFile = System.sizeFile
local doesFileExist = System.doesFileExist
local removeDirectory = RemoveDirectory
local getImageFormat = System.getImageFormat
local isImageAnimated = System.isImageAnimated

local function img2bytes(width, height, dScale)
	return bit32.band(width + 7, bit32.bnot(7)) * height * 4 / (dScale * dScale) + 1024
end

local function mark_image_failed(task)
	if task and task.Index == "Image" and type(task.Table) == "table" and task.Table ~= TRASH then
		task.Table.LoadFailed = true
	end
end

local is_net_inited = false

---Updates threads tasks
function Threads.update()
	if #delayedTasks > 0 then
		local now = Timer.getTime(GlobalTimer)
		local i = 1
		while i <= #delayedTasks do
			local entry = delayedTasks[i]
			if entry.ready_at <= now then
				table.remove(delayedTasks, i)
				local task = entry.task
				if task.Type ~= "Skip" and (task.UniqueKey == nil or uniques[task.UniqueKey] == task) then
					orderList[#orderList + 1] = task
				end
			else
				i = i + 1
			end
		end
	end
	if is_net_inited and not currentTask and #orderList == 0 and #delayedTasks == 0 then
		Network.term()
		is_net_inited = false
	end
	if not is_net_inited and (#orderList ~= 0 or currentTask or #delayedTasks ~= 0) then
		Network.init()
		is_net_inited = true
	end
	if (#orderList == 0 and not currentTask) or System.getAsyncState() == 0 then
		return
	end
	if not currentTask then
		local new_order = {}
		for i = 1, #orderList do
			if orderList[i].Type == "Skip" then
				logger:info("NET: Skip", Color.new(255, 255, 0))
			else
				new_order[#new_order + 1] = orderList[i]
			end
		end
		orderList = new_order
		if #orderList == 0 then
			return
		end
		currentTask = table.remove(orderList, 1)
		currentTask.Final = true
		if currentTask.Type == "StringRequest" then
			if currentTask.Link then
				Network.requestStringAsync(currentTask.Link, USERAGENT, currentTask.HttpMethod, currentTask.PostData, currentTask.ContentType, currentTask.Cookie, currentTask.Header1, currentTask.Header2, currentTask.Header3, currentTask.Header4, "", currentTask.Proxy, currentTask.ProxyAuth)
			else
				logger:error("No Link given or internet connection problem")
				uniques[currentTask.UniqueKey] = nil
				currentTask = nil
			end
		elseif currentTask.Type == "FileDownload" or currentTask.Type == "ImageDownload" then
			if doesFileExist(currentTask.Path) then
				deleteFile(currentTask.Path)
			end
			if currentTask.Link then
				if currentTask.Path then
					Network.downloadFileAsync(currentTask.Link, currentTask.Path, USERAGENT, currentTask.HttpMethod, currentTask.PostData, currentTask.ContentType, currentTask.Cookie, currentTask.Header1, currentTask.Header2, currentTask.Header3, currentTask.Header4, currentTask.Proxy, currentTask.ProxyAuth)
					if currentTask.Type == "ImageDownload" then
						currentTask.Type = "Image"
						currentTask.Final = false
					end
				else
					logger:error("No Path given")
					mark_image_failed(currentTask)
					uniques[currentTask.UniqueKey] = nil
					currentTask = nil
				end
			else
				logger:error("No Link given or internet connection problem")
				mark_image_failed(currentTask)
				uniques[currentTask.UniqueKey] = nil
				currentTask = nil
			end
		elseif currentTask.Type == "UnZip" then
			if currentTask.DestPath then
				removeDirectory(currentTask.DestPath)
				if currentTask.Path then
					System.extractZipAsync(currentTask.Path, currentTask.DestPath)
				else
					logger:error("No Path given")
					uniques[currentTask.UniqueKey] = nil
					currentTask = nil
				end
			else
				logger:error("No DestPath given")
				uniques[currentTask.UniqueKey] = nil
				currentTask = nil
			end
		elseif currentTask.Type == "UnZipFile" then
			if currentTask.Extract then
				if currentTask.DestPath then
					if currentTask.Path then
						System.extractFromZipAsync(currentTask.Path, currentTask.Extract, currentTask.DestPath)
					else
						logger:error("No Path given")
						uniques[currentTask.UniqueKey] = nil
						currentTask = nil
					end
				else
					logger:error("No DestPath given")
					uniques[currentTask.UniqueKey] = nil
					currentTask = nil
				end
			else
				logger:error("No Extract file path given")
				uniques[currentTask.UniqueKey] = nil
				currentTask = nil
			end
		end
		if currentTask then
			logger:info(string.format("NET: #%s %s", 4 - currentTask.Retry, currentTask.Link or currentTask.Path or currentTask.UniqueKey), Color.new(0, 255, 0))
		end
	else
		logger:info("(" .. currentTask.Type .. ")" .. (currentTask.Link or currentTask.Path or currentTask.UniqueKey), Color.new(0, 255, 0))
		local saveFunction = function()
			TRASH.Type = currentTask.Type
			TRASH.Link = currentTask.Link
			if currentTask.Type == "StringRequest" then
				currentTask.Table[currentTask.Index] = getAsyncResult() or ""
				local len = #currentTask.Table[currentTask.Index]
				if len > 0 then
					bytes = bytes + len
					if len < 100 then
						logger:info("NET:" .. currentTask.Table[currentTask.Index])
					end
				end
			elseif currentTask.Type == "Image" then
				if doesFileExist(currentTask.Path) then
					local Width, Height = System.getPictureResolution(currentTask.Path)
					if not Width or Width < 0 then
						currentTask.Type = currentTask.Link and "ImageDownload" or currentTask.Type
						if currentTask.Type == "ImageDownload" then
							error("Redownloading file")
						elseif currentTask.Type == "Image" then
							logger:error("File you loading isn't picture")
							mark_image_failed(currentTask)
							uniques[currentTask.UniqueKey] = nil
							currentTask = nil
							return
						end
					end
					logger:info(Width .. "x" .. Height .. " Image got")
					if img2bytes(Width, Height, 1) > Graphics.getFreeMemory() and Height <= 4096 and Height / Width <= 2 then
						logger:error("No enough memory to load image")
						mark_image_failed(currentTask)
						uniques[currentTask.UniqueKey] = nil
						currentTask = nil
					else
						if Height > 4096 and Height / Width > 2 and not currentTask.MaxHeight then
							if img2bytes(Width, Height, 1) > Graphics.getFreeMemory() then
								if img2bytes(Width, Height, 2) > Graphics.getFreeMemory() then
									logger:error("No enough memory to load image")
									mark_image_failed(currentTask)
									uniques[currentTask.UniqueKey] = nil
									currentTask = nil
								else
									currentTask.Image = {
										Width = Width / 2,
										Height = Height / 2,
										RealWidth = Width,
										RealHeight = Height,
										Parts = math.ceil(Height / 8192)
									}
								end
							else
								currentTask.Image = {
									Width = Width,
									Height = Height,
									RealWidth = Width,
									RealHeight = Height,
									Parts = math.ceil(Height / 4096)
								}
							end
							logger:info(currentTask.Image.Parts)
							currentTask.Type = "ImageLoadTable"
						else
							local scale = 1
							if currentTask.MaxWidth and currentTask.MaxHeight then
								if Width > Height then
									scale = Width / currentTask.MaxWidth
								else
									scale = Height / currentTask.MaxHeight
								end
							elseif currentTask.MaxWidth then
								scale = Width / currentTask.MaxWidth
							elseif currentTask.MaxHeight then
								scale = Height / currentTask.MaxHeight
							end
							if scale <= 1 then
								scale = 1
							elseif scale <= 2 then
								scale = 2
							elseif scale <= 4 then
								scale = 4
							elseif scale <= 8 then
								scale = 8
							elseif scale <= 16 then
								scale = 16
							elseif scale <= 32 then
								scale = 32
							else
								scale = 64
							end
							local format = getImageFormat(currentTask.Path)
							if scale == 1 and currentTask.Animated and (format == "gif" or format == "webp") and isImageAnimated(currentTask.Path) then
								Graphics.loadGifAsync(currentTask.Path, scale)
								currentTask.Type = "ImageLoad"
								currentTask.Animated = true
							else
								Graphics.loadImageAsync(currentTask.Path, scale)
								currentTask.Type = "ImageLoad"
								currentTask.Animated = false
							end
						end
					end
				else
					currentTask.Type = currentTask.Link and "ImageDownload" or currentTask.Type
					if currentTask.Type == "ImageDownload" then
						error("(Image)File not found")
					elseif currentTask.Type == "Image" then
						logger:error("(Image)File not found")
						mark_image_failed(currentTask)
						uniques[currentTask.UniqueKey] = nil
						currentTask = nil
						return
					end
				end
				return
			elseif currentTask.Type == "ImageLoad" then
				local image = nil
				if doesFileExist(currentTask.Path) then
					if currentTask.Animated then
						local res = getAsyncResult()
						if res ~= nil then
							local gif = Graphics.returnGif(res)
							if gif ~= nil then
								currentTask.Table[currentTask.Index] = {}
								for i = 1, #gif do
									currentTask.Table[currentTask.Index][i] = {
										Image = Image:new(gif[i].image, FILTER_LINEAR),
										Delay = gif[i].delay
									}
								end
								currentTask.Table[currentTask.Index].Height = Graphics.getImageHeight(gif[1].image)
								currentTask.Table[currentTask.Index].Width = Graphics.getImageWidth(gif[1].image)
								image = currentTask.Table[currentTask.Index]
							end
						end
					else
						image = Image:new(getAsyncResult(), FILTER_LINEAR)
						currentTask.Table[currentTask.Index] = image
					end
					if image then
						currentTask.Final = true
					else
						logger:error("Failed to load image")
						mark_image_failed(currentTask)
					end
				else
					logger:error("(ImageLoad)File not found")
					mark_image_failed(currentTask)
				end
			elseif currentTask.Type == "ImageLoadTable" then
				if not currentTask.Image.i then
					currentTask.Image.i = 0
					currentTask.Table[currentTask.Index] = {}
					currentTask.Table[currentTask.Index].Parts = currentTask.Image.Parts
					currentTask.Table[currentTask.Index].SliceHeight = math.floor(currentTask.Image.Height / currentTask.Image.Parts)
					currentTask.Table[currentTask.Index].Height = currentTask.Image.Height
					currentTask.Table[currentTask.Index].Width = currentTask.Image.Width
					currentTask.Image.free = function(self)
						for i = 1, #self do
							if self[i] and self[i].free then
								self[i]:free()
							end
						end
					end
				elseif currentTask.Image.i < currentTask.Image.Parts then
					currentTask.Image.i = currentTask.Image.i + 1
					if currentTask.Table[currentTask.Index] == TRASH.Garbadge then
						TRASH.Garbadge = Image:new(getAsyncResult())
						TRASH.Type = "ImageLoadTable2"
						return
					end
					currentTask.Table[currentTask.Index][currentTask.Image.i] = Image:new(getAsyncResult(), FILTER_LINEAR)
					if not currentTask.Table[currentTask.Index][currentTask.Image.i] then
						error("error with part function")
					else
						logger:info(string.format("Got %s image", currentTask.Image.i))
					end
				else
					currentTask.Final = true
					uniques[currentTask.UniqueKey] = nil
					currentTask = nil
					return
				end
				local sliceHeight = math.floor(currentTask.Image.RealHeight / currentTask.Image.Parts)
				local Height = sliceHeight
				if currentTask.Image.i == currentTask.Image.Parts - 1 then
					Height = currentTask.Image.RealHeight - (currentTask.Image.i) * Height
				end
				if currentTask.Image.i < currentTask.Image.Parts then
					logger:info(string.format("Getting %s %sx%s Image", sliceHeight * currentTask.Image.i, currentTask.Image.RealWidth, Height))
					Graphics.loadPartImageAsync(currentTask.Path, 0, sliceHeight * currentTask.Image.i, currentTask.Image.RealWidth, Height)
				else
					uniques[currentTask.UniqueKey] = nil
					currentTask = nil
				end
				return
			elseif currentTask.Type == "FileDownload" then
				if doesFileExist(currentTask.Path) then
					local handle = openFile(currentTask.Path, FREAD)
					bytes = bytes + sizeFile(handle)
					closeFile(handle)
				end
			elseif currentTask.Type == "Skip" then
				logger:error("WOW HOW THAT HAPPENED?")
			end
			uniques[currentTask.UniqueKey] = nil
			currentTask = nil
		end
		local tempTask = currentTask
		local success, err = pcall(saveFunction)
		if success then
			if currentTask == nil then
				if tempTask.OnComplete then
					tempTask.OnComplete()
					logger:info("OnComplete executing for " .. tempTask.Type .. " " .. (tempTask.Link or tempTask.Path or tempTask.UniqueKey))
				end
				if tempTask.Final then
					if tempTask.OnFinalComplete then
						tempTask.OnFinalComplete()
					end
				end
			end
		elseif currentTask ~= nil then
			logger:error("NET: " .. err)
			currentTask.Retry = currentTask.Retry - 1
			if currentTask.Retry > 0 and currentTask.Table ~= TRASH then
				local delay = RETRY_DELAYS[currentTask.Retry]
				if delay then
					delayedTasks[#delayedTasks + 1] = {
						task = currentTask,
						ready_at = Timer.getTime(GlobalTimer) + delay
					}
				else
					table.insert(orderList, currentTask)
				end
			else
				mark_image_failed(currentTask)
				uniques[currentTask.UniqueKey] = nil
			end
			currentTask = nil
		end
	end
	if TRASH.Garbadge then
		if TRASH.Type == "ImageLoad" then
			logger:info("NET:(Freeing Image)", Color.new(255, 0, 255))
			if TRASH.Garbadge and TRASH.Garbadge.free then
				TRASH.Garbadge:free()
			end
		elseif TRASH.Type == "ImageLoadTable2" then
			logger:info("NET:(Freeing Table Image)", Color.new(255, 0, 255))
			if TRASH.Garbadge and TRASH.Garbadge.free then
				TRASH.Garbadge:free()
			end
		end
		TRASH.Garbadge = nil
	end
end

---Delete all traces
function Threads.clear()
	orderList = {}
	delayedTasks = {}
	uniques = {}
	if currentTask ~= nil then
		currentTask.Table = TRASH
		currentTask.Index = "Garbadge"
		Network.stopCurrentDownload()
	end
end

---Gives boolean that is any task is running
function Threads.isDownloadRunning()
	return System.getAsyncState() == 0 or #orderList ~= 0 or #delayedTasks ~= 0 or currentTask ~= nil
end

---You can use Network function in here if you sure that your function is safe
function Threads.netActionUnSafe(foo)
	if not is_net_inited then
		Network.init()
		local result = foo()
		Network.term()
		return result
	else
		return foo()
	end
end

---Add Network function that uses curl in Task and execute it
function Threads.netActionSafe(foo)
	repeat
	until System.getAsyncState() ~= 0
	return Threads.netActionUnSafe(foo)
end

---Checks if given parameters is enough to execute task
local function taskcheck(t)
	local task = t
	if task.Type == "FileDownload" then
		if task.Link and task.Path then
			return true
		end
	else
		return true
	end
	return false
end

---@param uniqueKey any
---@param t table of parameters
---@param foo function
---Adds task to order with given `t` parameters
local function taskete(uniqueKey, t, foo)
	if uniqueKey and uniques[uniqueKey] and taskcheck(t) or not uniqueKey then
		return false
	end
	local newTask = {
		Type = t.Type,
		Link = t.Link,
		Table = t.Table,
		Index = t.Index,
		DestPath = t.DestPath,
		Header1 = t.Header1 or "",
		Header2 = t.Header2 or "",
		Header3 = t.Header3 or "",
		Header4 = t.Header4 or "",
		MaxHeight = t.MaxHeight,
		MaxWidth = t.MaxWidth,
		Animated = t.Animated,
		OnComplete = t.OnComplete,
		OnFinalComplete = t.OnFinalComplete,
		Extract = t.Extract,
		Path = t.Path and (t.Path:find("^...?0:") and t.Path or ("ux0:data/noboru/" .. t.Path)) or IMAGE_CACHE_PATH,
		Retry = 3,
		HttpMethod = t.HttpMethod or GET_METHOD,
		PostData = t.PostData or "",
		ContentType = t.ContentType or XWWW,
		Cookie = t.Cookie or "",
		UniqueKey = uniqueKey
	}
	if type(newTask.Link) == "table" then
		local t = newTask.Link
		newTask.Link = t.Link
		newTask.Header1 = t.Header1 or newTask.Header1 or ""
		newTask.Header2 = t.Header2 or newTask.Header2 or ""
		newTask.Header3 = t.Header3 or newTask.Header3 or ""
		newTask.Header4 = t.Header4 or newTask.Header4 or ""
		newTask.HttpMethod = t.HttpMethod or newTask.HttpMethod or GET_METHOD
		newTask.PostData = t.PostData or newTask.PostData or ""
		newTask.ContentType = t.ContentType or newTask.ContentType or XWWW
		newTask.Cookie = t.Cookie or newTask.Cookie or ""
	end
	if type(newTask.Link) == "string" then
		newTask.Link = newTask.Link:match("^(.-)%s*$") or ""
		newTask.Link = newTask.Link:gsub("([^%%])%%([^%%])", "%1%%%%%2"):gsub(" ", "%%%%20"):gsub("([^%%])%%$", "%1%%%%"):gsub("^%%([^%%])", "%%%%%1")
	end
	newTask.Proxy = Settings.UseProxy and (Settings.ProxyIP .. ":" .. Settings.ProxyPort) or ""
	newTask.ProxyAuth = Settings.UseProxyAuth and Settings.ProxyAuth or ""
	foo(newTask)
	uniques[uniqueKey] = newTask
	return true
end

local function taskinsert(task)
	table.insert(orderList, 1, task)
end

---@param uniqueKey string
---@param t table
---@return boolean
---Inserts task to threads
function Threads.insertTask(uniqueKey, t)
	return taskete(uniqueKey, t, taskinsert)
end

local function task_add(task)
	orderList[#orderList + 1] = task
end

---@param uniqueKey string
---@param t table
---@return boolean
---Adds task to threads
function Threads.addTask(uniqueKey, t)
	return taskete(uniqueKey, t, task_add)
end

---Terminates Threads functions and net features
function Threads.terminate()
	if is_net_inited then
		Threads.clear()
		while currentTask do
			Threads.update()
		end
		Network.term()
		is_net_inited = false
	end
end

function Threads.getProgress(uniqueKey)
	local task = uniques[uniqueKey]
	if task then
		if currentTask == task then
			if task.Type == "ImageDownload" or task.Type == "StringRequest" or task.Type == "FileDownload" or (task.Type == "Image" and task.Link) then
				return math.max(math.min(1, Network.getDownloadedBytes() / Network.getTotalBytes()), 0)
			else
				return 1
			end
		else
			return 0
		end
	end
	return 0
end

---@param uniqueKey string
---Removes task by `UniqueKey`
function Threads.remove(uniqueKey)
	if uniques[uniqueKey] then
		if currentTask == uniques[uniqueKey] then
			currentTask.Table, currentTask.Index = TRASH, "Garbadge"
			Network.stopCurrentDownload()
		else
			uniques[uniqueKey].Type = "Skip"
		end
		uniques[uniqueKey] = nil
	end
end

---@param uniqueKey string
---Checks if task is in order by `UniqueKey`
function Threads.check(uniqueKey)
	return uniques[uniqueKey] ~= nil
end

---@return number
---Returns count of bytes downloaded by Threads functions
function Threads.getMemoryDownloaded()
	return bytes
end

---@return integer number of tasks
---Returns quantity of tasks in order
function Threads.getTasksNum()
	return #orderList + #delayedTasks + (currentTask and 1 or 0)
end

function Threads.getNonSkipTasksNum()
	local c = 0
	for i = 1, #orderList do
		if orderList[i].Type ~= "Skip" then
			c = c + 1
		end
	end
	for i = 1, #delayedTasks do
		if delayedTasks[i].task.Type ~= "Skip" then
			c = c + 1
		end
	end
	return c + (currentTask and currentTask.Type ~= "Skip" and 1 or 0)
end
