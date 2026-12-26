---creckeryop 2024
---@class Stream<T>
---@overload fun(elements :T[]): Stream<T>
local Stream = {}
Stream.__index = Stream

---@generic T
---@param list T[]
---@return T[]
local function duplicate(list)
    local items = {}

    for i, value in ipairs(list) do
        items[i] = value
    end

    return items
end

---@param list T[]
---@return Stream<T>
function Stream.new(list)
    local o = {
        items = duplicate(list)
    }

    return setmetatable(o, Stream)
end

---@generic U
---@param mapping_function fun(value: T): U
---@return Stream<U>
function Stream:map(mapping_function)
    for i, v in ipairs(self.items) do
        self.items[i] = mapping_function(v)
    end

    return self
end

---@generic U
---@param mapping_function fun(value: T): U[]
function Stream:flat_map(mapping_function)
    local new_items = {}
    for _, v in ipairs(self.items) do
        local result = mapping_function(v)
        for _, inner_v in ipairs(result) do
            new_items[#new_items + 1] = inner_v
        end
    end

    self.items = new_items

    return self
end

---@param filter_function fun(value: T): boolean
---@return Stream<T>
function Stream:filter(filter_function)
    local new_items = {}

    for _, v in ipairs(self.items) do
        if filter_function(v) then
            new_items[#new_items + 1] = v
        end
    end

    self.items = new_items

    return self
end

---@param delimiter string
---@return string
function Stream:join(delimiter)
    return table.concat(self.items, delimiter)
end

---@generic T
---@param item T
---@param partial_equality_map T
---@return boolean
local function partial_equality_check(item, partial_equality_map)
    for key, value in pairs(partial_equality_map) do
        if item[key] ~= value then
            return false
        end
    end
    return true
end

---@param equal_map T
---@return boolean
function Stream:contains(equal_map)
    for _, item in ipairs(self.items) do
        if type(item) ~= "table" then
            return item == equal_map
        elseif partial_equality_check(item, equal_map) then
            return true
        end
    end

    return false
end

---@param item T
---@return Stream<T>
function Stream:push(item)
    self.items[#self.items + 1] = item
    return self
end

---@return T[]
function Stream:to_list()
    return self.items
end

return Stream.new
