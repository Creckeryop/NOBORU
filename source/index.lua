package.path = "app0:?.lua;app0:libs/?.lua;app0:modules/?.lua"

local logger = require("logger").new("index")

local doesDirExist = System.doesDirExist
local listDirectory = System.listDirectory
local deleteFile = System.deleteFile
local deleteDirectory = System.deleteDirectory

DRAW_PHASE = false

local oldInit = Graphics.initBlend
local oldTerm = Graphics.termBlend

function Graphics.initBlend()
	DRAW_PHASE = true
	oldInit()
end

function Graphics.termBlend()
	DRAW_PHASE = false
	oldTerm()
end

---@param path string
---DFS directory removing
local function removeDirectory(path)
	if doesDirExist(path) then
		local dir = listDirectory(path) or {}
		for i = 1, #dir do
			local f = dir[i]
			if f.directory then
				removeDirectory(path .. "/" .. f.name)
			else
				deleteFile(path .. "/" .. f.name)
				logger:info("Delete " .. path .. "/" .. f.name)
			end
		end
		deleteDirectory(path)
		logger:info("Delete " .. path)
	end
end

RemoveDirectory = removeDirectory

if System.checkApp("NOBORUPDT") then
	System.removeApp("NOBORUPDT")
	removeDirectory("ux0:data/noboru/NOBORU")
end

System.removeApp = nil
System.checkApp = nil

local suc, err = xpcall(dofile, debug.traceback, "app0:main.lua")
if not suc then
	if DRAW_PHASE then
		oldTerm()
	end
	error(err)
end
