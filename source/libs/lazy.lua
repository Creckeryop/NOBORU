---creckeryop 2024
---@class Lazy<T>
---@field get fun(): T
---@overload fun(): T

local lazy_mt = {}

---@generic T
---@param self Lazy<T>
---@return T
lazy_mt.__call = function(self)
    return self.get()
end

---@generic T
---@param supplier fun(): T
---@return Lazy<T>
return function(supplier)
    local init = false
    local value

    return setmetatable({
        get = function()
            if not init then
                value = supplier()
                init = true
            end
            return value
        end
    }, lazy_mt)
end
