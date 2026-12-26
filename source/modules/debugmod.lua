Debug = {}

local Logger = require("logger")

local status = 0
local maxDebug = 2

local pad, oldPad = 0, 0

function Debug.input()
	oldPad, pad = pad, Controls.read()
	if bit32.bxor(pad, SCE_CTRL_START + SCE_CTRL_LEFT) == 0 and bit32.bxor(oldPad, SCE_CTRL_START + SCE_CTRL_LEFT) ~= 0 then
		status = (status + 1) % maxDebug
	end
end

local sleep = System.wait
function Debug.update()
	sleep(100)
end

local getRAM = System.getFreeRamMemory

local LOG_COLORS = {
	[0] = Color.new(128, 0, 128),
	[1] = Color.new(255, 0, 0),
	[2] = Color.new(255, 255, 0),
	[3] = Color.new(255, 255, 255),
	[4] = Color.new(78, 128, 229),
	[5] = Color.new(128, 128, 128)
}

local LOG_TYPES = {
	[0] = "FATAL",
	[1] = "ERROR",
	[2] = "WARN",
	[3] = "INFO",
	[4] = "DEBUG",
	[5] = "TRACE"
}

local function splitLines(text)
	text = tostring(text):gsub("\r\n", "\n"):gsub("\r", "\n")
	local lines = {}
	for line in (text .. "\n"):gmatch("(.-)\n") do
		lines[#lines + 1] = line
	end
	return lines
end

local function chunkLine(text, width)
	local chunks = {}
	if #text == 0 then
		return { "" }
	end
	for i = 1, #text, width do
		chunks[#chunks + 1] = text:sub(i, i + width - 1)
	end
	return chunks
end

local function drawLogs(filter_name)
	Graphics.fillRect(0, 960, 70, 544, Color.new(0, 0, 0, 128))
	local records = Logger.find_all()
	local y = 524
	for i = 1, #records do
		local record = records[i]
		if not filter_name or record.name == filter_name then
			local lines = splitLines(record.message)
			for j = #lines, 1, -1 do
				local text = lines[j]
				if j == 1 then
					text = string.format(
						"[%s] [%s] [%s] %s",
						record.datetime,
						LOG_TYPES[record.level] or tostring(record.level),
						record.name,
						text
					)
				end
				local chunks = chunkLine(text, 120)
				for k = #chunks, 1, -1 do
					Font.print(MONO16, 0, y, chunks[k], LOG_COLORS[record.level] or COLOR_WHITE)
					y = y - 20
					if y < 60 then
						return
					end
				end
			end
		end
	end
end

function Debug.draw()
	if status == 1 then
		Graphics.fillRect(0, 960, 0, 20, Color.new(0, 0, 0, 128))
		Font.print(FONT16, 0, 0, "TASKS " .. Threads.getNonSkipTasksNum(), COLOR_WHITE)
		Font.print(FONT16, 930, 0, System.getAsyncState(), COLOR_WHITE)
		local netMemoryUsed = "NET: " .. BytesToStr(Threads.getMemoryDownloaded())
		Font.print(FONT16, 720 - Font.getTextWidth(FONT16, netMemoryUsed) / 2, 0, netMemoryUsed, Color.new(0, 255, 0))
		local varMemoryUsed = "VAR: " .. BytesToStr(collectgarbage("count") * 1024)
		Font.print(FONT16, 480 - Font.getTextWidth(FONT16, varMemoryUsed) / 2, 0, varMemoryUsed, Color.new(255, 128, 0))
		local ramMemoryUsed = "FREE_RAM: " .. BytesToStr(getRAM())
		Font.print(FONT16, 480 - Font.getTextWidth(FONT16, ramMemoryUsed) / 2, 20, ramMemoryUsed, Color.new(255, 128, 0))
		local texMemoryUsed = "GPU: " .. BytesToStr(GetGPUMemoryUsed())
		Font.print(FONT16, 240 - Font.getTextWidth(FONT16, texMemoryUsed) / 2, 0, texMemoryUsed, Color.new(0, 0, 255))
		local gpuMemoryFree = "FREE_GPU: " .. BytesToStr(Graphics.getFreeMemory())
		Font.print(FONT16, 240 - Font.getTextWidth(FONT16, gpuMemoryFree) / 2, 20, gpuMemoryFree, Color.new(0, 0, 255))
		drawLogs(nil)
	elseif status == 2 then
		Graphics.fillRect(0, 960, 0, 20, Color.new(0, 0, 0, 128))
		local text = "CATALOGS CHECK MODE: Press Select on catalog to check"
		Font.print(FONT16, 480 - Font.getTextWidth(FONT16, text) / 2, 0, text, COLOR_WHITE)
		drawLogs("parserchecker")
	end
end

function Debug.getStatus()
	return status
end

function Debug.upgradeDebugMenu()
	maxDebug = 3
end
