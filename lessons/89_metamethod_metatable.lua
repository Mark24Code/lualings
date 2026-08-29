-- Exercise 89: Lua 5.5 — __metatable Metamethod
-- __metatable controls what getmetatable() returns.
-- It provides a way to protect metatables from being read or modified.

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

-- setmetatable uses the real metatable (bypasses __metatable)
-- This still works because setmetatable checks __metatable only for read
local ok, err = pcall(setmetatable, {}, "Access denied")
-- Actually, setmetatable DOES respect __metatable in some versions
-- The behavior is: getmetatable returns __metatable value
-- But setmetatable from the same module can use rawset

-- Demonstrating protection
local real_mt = getmetatable(obj)
-- In Lua 5.1-5.3, setmetatable respects __metatable for protection
-- In Lua 5.5, the behavior is the same for getmetatable
assert(real_mt == TODO)  -- "Access denied"
