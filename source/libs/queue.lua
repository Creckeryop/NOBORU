---creckeryop 2025
---@class Queue<T> : table<integer, T>
---@field private first integer
---@field private last integer
---@overload fun(): Queue<T>
local Queue = {}
Queue.__index = Queue

---@type fun(): Queue<T>
Queue.__call = function(t)
    return t:new()
end

---Creates queue
---@generic T
---@return Queue<T>
function Queue:new()
    return setmetatable({ first = 1, last = 0 }, self)
end

---Pops first element of queue
---@return T?
function Queue:dequeue()
    if self.first > self.last then
        return nil
    end
    local value = self[self.first]
    self[self.first] = nil
    self.first = self.first + 1
    return value
end

---Pushes new element in queue
---@param value T?
function Queue:enqueue(value)
    self.last = self.last + 1
    self[self.last] = value
end

---Pushes new element at the start of queue
---@param value T?
function Queue:push_front(value)
    self.first = self.first - 1
    self[self.first] = value
end

---Returns last element of queue
---
---Returns `nil` on empty
---@return T?
function Queue:get_last()
    return self[self.last]
end

---Returns first element of queue
---
---Returns `nil` on empty
---@return T?
function Queue:get_first()
    return self[self.first]
end

---Checks if queue is empty
---@return boolean
function Queue:is_empty()
    return self.first > self.last
end

---Checks if queue is not empty
---@return boolean
function Queue:is_not_empty()
    return self.first <= self.last
end

---Returns count of elements
---@return integer
function Queue:size()
    return self.last - self.first + 1
end

---Removes first occurrence of value
---@param value T
---@return boolean
function Queue:remove(value)
    for i = self.first, self.last do
        if self[i] == value then
            for j = i, self.last - 1 do
                self[j] = self[j + 1]
            end
            self[self.last] = nil
            self.last = self.last - 1
            return true
        end
    end
    return false
end

---Removes all occurrences of value
---@param value T
---@return number
function Queue:remove_all(value)
    local count = 0
    for i = self.first, self.last do
        if self[i] == value then
            for j = i, self.last - 1 do
                self[j] = self[j + 1]
            end
            self[self.last] = nil
            self.last = self.last - 1
            count = count + 1
        end
    end
    return count
end

setmetatable(Queue, {
    __call = function(cls, ...)
        return cls:new(...)
    end
})

return Queue
