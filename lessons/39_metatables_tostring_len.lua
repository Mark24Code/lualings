-- Exercise 39: __tostring and __len
-- __tostring controls what tostring() and print() display.
-- __len controls what # returns.

local Vector = {}
Vector.__index = Vector

function Vector.new(x, y)
    return setmetatable({ x = x, y = y }, Vector)
end

Vector.__tostring = function(self)
    return string.format("Vector(%d, %d)", self.x, self.y)
end

Vector.__len = function(self)
    -- Return the magnitude (simplified: just x + y for this exercise)
    return self.x + self.y
end

local v = Vector.new(3, 4)

assert(tostring(v) == TODO)
assert(#v == TODO)

-- Without __tostring, tables print as table addresses
local plain = {1, 2, 3}
local plain_str = tostring(plain)
assert(plain_str:match("^table:") == TODO)

-- With __tostring, we control the representation
assert(tostring(v) ~= plain_str)
