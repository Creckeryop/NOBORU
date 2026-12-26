---creckeryop 2026
---@class SizedLRUCacheEntry<T>
---@field value T
---@field next SizedLRUCacheEntry<T>?
---@field prev SizedLRUCacheEntry<T>?
---@field size number

---@class SizedLRUCache<T>
---@field private size number
---@field private limit number
---@field private map table<T, SizedLRUCacheEntry<T>?>
---@field private head SizedLRUCacheEntry<T>?
---@field private tail SizedLRUCacheEntry<T>?
local SizedLRUCache = {}
SizedLRUCache.__index = SizedLRUCache

---Creates cache
---@param limit number
---@return SizedLRUCache<T>
function SizedLRUCache.new(limit)
    local o = {
        head = nil,
        tail = nil,
        map = {},
        limit = limit,
        size = 0
    }

    return setmetatable(o, SizedLRUCache)
end

---Puts value
---@param value T
---@param size number
---@param can_evict (fun(victim: T): boolean)?
---@return T[], boolean inserted
function SizedLRUCache:put(value, size, can_evict)
    assert(size <= self.limit, "Bag limit exceeded " .. size .. " > " .. self.limit)

    local entry = self.map[value]
    if entry then
        self:actualize(value)
        return {}, true
    end

    local dequeued = self:free(self.limit - size, can_evict)
    if self.size + size > self.limit then
        return dequeued, false
    end

    entry = { value = value, size = size, next = nil, prev = nil }

    entry.next = self.head
    if self.head then
        self.head.prev = entry
    else
        self.tail = entry
    end
    self.head = entry

    self.map[value] = entry
    self.size = self.size + size

    return dequeued, true
end

---Checks if size fits
---@param size number
---@param can_evict (fun(victim: T): boolean)?
---@return boolean
function SizedLRUCache:can_evict_enough(size, can_evict)
    local available = self.limit - self.size
    if available >= size then
        return true
    end

    local entry = self.tail
    while entry ~= nil and available < size do
        if can_evict == nil or can_evict(entry.value) then
            available = available + entry.size
        end
        entry = entry.prev
    end
    return available >= size
end

---Puts all values
---@param values { value: T, size: number }[]
---@return T[]
function SizedLRUCache:put_all(values)
    local all_dequeued = {}
    for _, pair in ipairs(values) do
        local dequeued = self:put(pair.value, pair.size)
        for _, key in ipairs(dequeued) do
            all_dequeued[#all_dequeued + 1] = key
        end
    end
    return all_dequeued
end

---Moves value to front
---@param value T
---@return boolean
function SizedLRUCache:actualize(value)
    local entry = self.map[value]
    if entry == nil or entry.prev == nil then
        return entry ~= nil
    end
    ---@cast self.head SizedLRUCacheEntry<T>

    if entry.next then
        entry.next.prev = entry.prev
    else
        self.tail = entry.prev
    end
    entry.prev.next = entry.next

    entry.prev = nil
    entry.next = self.head
    self.head.prev = entry
    self.head = entry

    return true
end

---@private
---@param entry SizedLRUCacheEntry<T>
---@return T
function SizedLRUCache:unlink_entry(entry)
    if entry.prev then
        entry.prev.next = entry.next
    else
        self.head = entry.next
    end

    if entry.next then
        entry.next.prev = entry.prev
    else
        self.tail = entry.prev
    end

    if self.head then
        self.head.prev = nil
    end

    if self.tail then
        self.tail.next = nil
    end

    self.map[entry.value] = nil
    self.size = self.size - entry.size
    return entry.value
end

---Removes value
---@param value T
---@return boolean
function SizedLRUCache:remove(value)
    local entry = self.map[value]
    if not entry then
        return false
    end

    self:unlink_entry(entry)
    return true
end

---Resizes cache
---@param new_limit number
---@return T[]
function SizedLRUCache:resize(new_limit)
    assert(new_limit >= 0, "Limit cannot be negative")

    if new_limit >= self.size then
        self.limit = new_limit
        return {}
    end

    local dequeued = self:free(new_limit)
    self.limit = new_limit
    return dequeued
end

---Evicts entries down to size
---@private
---@param size number
---@param can_evict (fun(victim: T): boolean)?
---@return T[]
function SizedLRUCache:free(size, can_evict)
    local dequeued = {}

    while self.size > size and self:is_not_empty() do
        local victim = self:pop_evictable(can_evict)
        if victim == nil then
            break
        end
        table.insert(dequeued, victim)
    end

    return dequeued
end

---Removes least recently used evictable value
---@param can_evict (fun(victim: T): boolean)?
---@return T?
function SizedLRUCache:pop_evictable(can_evict)
    local entry = self.tail
    while entry ~= nil do
        if can_evict == nil or can_evict(entry.value) then
            return self:unlink_entry(entry)
        end
        entry = entry.prev
    end
    return nil
end

---Removes least recently used value
---@return T?
function SizedLRUCache:pop()
    return self:pop_evictable(nil)
end

---Checks if cache is empty
function SizedLRUCache:is_empty()
    return self.head == nil
end

---Checks if cache is not empty
function SizedLRUCache:is_not_empty()
    return self.head ~= nil
end

---Returns limit
---@return number
function SizedLRUCache:get_limit()
    return self.limit
end

---Returns size
---@return number
function SizedLRUCache:get_size()
    return self.size
end

return SizedLRUCache.new
