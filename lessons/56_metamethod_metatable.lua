-- Exercise 56: Lua 5.5 — __metatable Field
-- __metatable is a metatable field (not a metamethod) that controls
-- what getmetatable() returns. It provides read-protection for metatables.

local Protected = {}
Protected.__index = Protected

function Protected.new(value)
    return setmetatable({ value = value }, Protected)
end

-- __metatable: what getmetatable() returns
Protected.__metatable = "Access denied"

local obj = Protected.new(42)

-- getmetatable returns the __metatable value, not the real metatable
assert(getmetatable(obj) == TODO)

-- Note: setmetatable() always sets the real metatable — __metatable only affects getmetatable()
local real_mt = getmetatable(obj)
assert(real_mt == TODO)  -- "Access denied"
