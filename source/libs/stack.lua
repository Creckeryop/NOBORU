---creckeryop 2025
---@class Stack<T>
---@field elements T[]
---@field count number
---@overload fun(): Stack<any>
local Stack = {}
Stack.__index = Stack

---Creates stack
---@return Stack<any>
function Stack.new()
    local o = {
        elements = {},
        count = 0
    }

    return setmetatable(o, Stack) 
end

---Pops and returns top element of stack
---@return T?
function Stack:pop()
    if self.count == 0 then
        return nil
    end
    local value = self.elements[self.count]
    self.elements[self.count] = nil
    self.count = self.count - 1
    return value
end

---Pushes new element in stack
---@param value T?
function Stack:push(value)
    self.count = self.count + 1
    self.elements[self.count] = value
    return true
end

---Returns top element of stack
---
---Returns `nil` on empty
---@return T?
function Stack:top()
    return self.elements[self.count]
end

---Checks if stack is empty
---@return boolean
function Stack:is_empty()
    return self.count == 0
end

---Checks if stack is not empty
---@return boolean
function Stack:is_not_empty()
    return self.count ~= 0
end

---Returns count of elements
---@return number
function Stack:get_count()
    return self.count
end

return Stack.new
