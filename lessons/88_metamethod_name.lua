-- Exercise 88: Lua 5.5 — __name Metamethod
-- The __name metamethod in the metatable provides a name for tostring()
-- and error messages.

local Point = {}
Point.__index = Point
Point.__name = "Point"

function Point.new(x, y)
    return setmetatable({ x = x, y = y }, Point)
end

function Point.__tostring(self)
    return string.format("Point(%d, %d)", self.x, self.y)
end

local p = Point.new(1, 2)
assert(tostring(p) == TODO)

-- Without __name, the error message shows the raw table
local plain = setmetatable({}, {})
local ok, err = pcall(function()
    error("test")
end)

-- With __name, type() shows the custom name
assert(type(p) == TODO)  -- still "table"

-- __name affects error messages
local ok2, err2 = pcall(function()
    local x = Point.new(1, 2)
    x.nonexistent()
end)
-- Error message includes the Point name
assert(ok2 == TODO)
