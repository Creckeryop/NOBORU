--[[
    Logger builder
]]

local os = os

---@class LoggerRecord
---@field name string
---@field level LoggerLevel
---@field message string
---@field datetime string

---@class Logger
---@field name string
local Logger = {
    limit = 40,
    ---@type LoggerRecord[]
    records = {},
}
Logger.__index = Logger

---@enum LoggerLevel
Logger.Level = {
    FATAL = 0,
    ERROR = 1,
    WARN = 2,
    INFO = 3,
    DEBUG = 4,
    TRACE = 5,
    ALL = 6
}

Logger.level = Logger.Level.DEBUG

local LOG_ANSI_COLORS = {
    [Logger.Level.FATAL] = "\27[35m",
    [Logger.Level.ERROR] = "\27[31m",
    [Logger.Level.WARN] = "\27[33m",
    [Logger.Level.INFO] = "\27[37m",
    [Logger.Level.DEBUG] = "\27[34m",
    [Logger.Level.TRACE] = "\27[90m"
}

---Creates new logger
---@param name string
---@return Logger
function Logger.new(name)
    return setmetatable({ name = name }, Logger)
end

---Returns all logger records
---
---@return LoggerRecord[]
function Logger.find_all()
    return Logger.records
end

---Sets limit for records store
---
---@param limit integer
function Logger.set_limit(limit)
    Logger.limit = limit
end

---Sets logger level
---
---@param level LoggerLevel
function Logger.set_level(level)
    Logger.level = level
end

local function to_iterator(_table)
    local i = 1
    return function()
        local value = _table[i]
        i = i + 1
        return value
    end
end

local function format_pattern(pattern, ...)
    local vararg_iterator = to_iterator({ ... })
    return (pattern:gsub("{}", function()
        local value = vararg_iterator()
        if type(value) == "table" then
            return encode_json(value)
        end
        return tostring(value)
    end))
end

---@param _logger Logger
---@param level LoggerLevel
---@param message any
---@overload fun(_logger: Logger, level: LoggerLevel, message: string, ...: any)
local function insert(_logger, level, message, ...)
    if level > Logger.level then
        return
    end

    if type(message) == "string" and select("#", ...) > 0 then
        local is_success, formatted_message = pcall(format_pattern, message, ...)
        if is_success then
            message = formatted_message
        end
    elseif type(message) ~= "string" then
        message = encode_json(message)
    end

    local clock = os.clock()
    local milliseconds = math.ceil((clock - math.ceil(clock)) * 1000) % 1000

    table.insert(Logger.records, 1, {
        name = _logger.name,
        level = level,
        message = message,
        datetime = os.date("%x %X") .. "." .. string.format("%03i", milliseconds)
    })

    for i = #Logger.records, Logger.limit + 1, -1 do
        Logger.records[i] = nil
    end

    if love ~= nil then
        local ansi = LOG_ANSI_COLORS[level] or ""
        print(ansi .. ("[%s] [%s] [%s] %s"):format(os.date("%x %X"), level, _logger.name, message) .. "\27[0m")
    end
end

---Creates fatal record
---
---@param message any
function Logger:fatal(message, ...)
    insert(self, Logger.Level.FATAL, message, ...)
end

---Creates error record
---
---@param message any
function Logger:error(message, ...)
    insert(self, Logger.Level.ERROR, message, ...)
end

---Creates warn record
---
---@param message any
function Logger:warn(message, ...)
    insert(self, Logger.Level.WARN, message, ...)
end

---Creates info record
---
---@param message any
function Logger:info(message, ...)
    insert(self, Logger.Level.INFO, message, ...)
end

---Creates debug record
---
---@param message any
function Logger:debug(message, ...)
    insert(self, Logger.Level.DEBUG, message, ...)
end

---Creates trace record
---
---@param message any
function Logger:trace(message, ...)
    insert(self, Logger.Level.TRACE, message, ...)
end

return Logger
