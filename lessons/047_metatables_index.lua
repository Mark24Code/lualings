-- Exercise 47: Metatables and __index
-- A metatable changes the behavior of a table when certain events occur.
-- __index is called when you access a key that doesn't exist.

local mt = {
    __index = function(t, key)
        return "missing:" .. key
    end
}

local t = {}
setmetatable(t, mt)

-- All key lookups on an empty table go through __index
assert(t.example == TODO)
assert(t.anything == TODO)

-- __index can also be a table (delegation pattern)
local defaults = {color = "red", size = 10}
local obj = setmetatable({}, { __index = defaults })

assert(obj.color == TODO)
assert(obj.size == TODO)
assert(obj.missing == TODO)  -- falls through to __index

-- Changing the metatable dynamically
setmetatable(obj, { __index = { color = "blue", speed = 100 } })
assert(obj.color == TODO)
assert(obj.speed == TODO)
