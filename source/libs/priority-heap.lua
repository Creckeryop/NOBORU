---creckeryop 2026
---@class PriorityHeap<T>
---@field private items T[]
---@field private compare fun(a: T, b: T): boolean
local PriorityHeap = {}
PriorityHeap.__index = PriorityHeap

---Creates new priority heap
---@generic T
---@param compare (fun(a: T, b: T): boolean)?
---@return PriorityHeap<T>
function PriorityHeap.new(compare)
    local o = {
        items = {},
        compare = compare or function(a, b) return a < b end
    }
    return setmetatable(o, PriorityHeap)
end

---Pushes value to heap
---@param value T
function PriorityHeap:push(value)
    assert(value ~= nil, "value must not be nil")

    local items = self.items
    table.insert(items, value)
    self:shift_up(#items)
end

---Returns top element
---@return T?
function PriorityHeap:peek()
    return self.items[1]
end

---Removes top element
---@return T?
function PriorityHeap:pop()
    local items = self.items
    if #items == 0 then
        return nil
    elseif #items == 1 then
        return table.remove(items)
    end

    local root = items[1]
    items[1] = table.remove(items)
    self:shift_down(1)
    return root
end

function PriorityHeap:remove(value)
    local old_size = #self.items
    if old_size == 0 then
        return
    end

    local new_items = {}
    local count_removed = 0

    for _, v in ipairs(self.items) do
        if v == value then
            count_removed = count_removed + 1
        else
            table.insert(new_items, v)
        end
    end

    self.items = new_items

    if count_removed > 0 and #self.items > 0 then
        self:rebuild()
    end

    return count_removed
end

function PriorityHeap:rebuild()
    local n = #self.items

    for i = math.floor(n / 2), 1, -1 do
        self:shift_down(i)
    end
end

---Returns heap size
---@return integer
function PriorityHeap:size()
    return #self.items
end

---Returns true if heap is empty
---@return boolean
function PriorityHeap:empty()
    return #self.items == 0
end

---Returns true if heap is not empty
---@return boolean
function PriorityHeap.not_empty(self)
    return #self.items ~= 0
end

---Shifts value up
---@private
function PriorityHeap:shift_up(index)
    local items = self.items
    local compare = self.compare
    local value = items[index]

    while index > 1 do
        local parent_index = math.floor(index / 2)
        local parent = items[parent_index]
        if not compare(value, parent) then
            break
        end

        items[index] = parent
        index = parent_index
    end

    items[index] = value
end

---Shifts value down
---@private
function PriorityHeap:shift_down(index)
    local items = self.items
    local compare = self.compare
    local value = items[index]
    local size = #items

    while true do
        local smallest = index
        local left = 2 * index
        local right = 2 * index + 1

        if left <= size and compare(items[left], items[smallest]) then
            smallest = left
        end
        if right <= size and compare(items[right], items[smallest]) then
            smallest = right
        end

        if smallest == index then
            break
        end

        items[index] = items[smallest]
        index = smallest
    end

    items[index] = value
end

return PriorityHeap.new
