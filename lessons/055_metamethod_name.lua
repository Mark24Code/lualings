-- Exercise 55: Lua 5.5 — __name Metatable Field
-- The __name field in a metatable provides a name for tostring()
-- and error messages. It is NOT a metamethod — it is a plain field.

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

-- __name does not change what type() returns — tables are still "table"
assert(type(p) == TODO)  -- still "table"

-- __name affects error messages by providing a readable name
-- When you call a non-function on a Point, the error includes "Point"
-- (without __name, it would just say "table")
local mt = getmetatable(p)
assert(mt.__name == TODO)
