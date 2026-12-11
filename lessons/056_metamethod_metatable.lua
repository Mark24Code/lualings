-- Exercise 56: Lua 5.5 — __metatable Field
-- 练习 56：Lua 5.5 —— __metatable 字段
-- __metatable is a metatable field (not a metamethod) that controls
-- __metatable 是一个元表字段（不是元方法），它控制
-- what getmetatable() returns. It provides read-protection for metatables.
-- getmetatable() 的返回值，为元表提供读取保护。

local Protected = {}
Protected.__index = Protected

function Protected.new(value)
    return setmetatable({ value = value }, Protected)
end

-- __metatable: what getmetatable() returns
-- __metatable：getmetatable() 的返回值
Protected.__metatable = "Access denied"

local obj = Protected.new(42)

-- getmetatable returns the __metatable value, not the real metatable
-- getmetatable 返回 __metatable 的值，而不是真正的元表
assert(getmetatable(obj) == TODO)

-- Note: setmetatable() always sets the real metatable — __metatable only affects getmetatable()
-- 注意：setmetatable() 总是设置真正的元表，__metatable 只影响 getmetatable()
local real_mt = getmetatable(obj)
assert(real_mt == TODO)  -- "Access denied" / 即 "Access denied"
