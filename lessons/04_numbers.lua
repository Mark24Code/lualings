-- Exercise 04: Numbers — Integers and Floats
-- Lua 5.5 has two numeric subtypes: integer and float.
-- A number literal with a decimal point or exponent is a float.
-- A number literal without is an integer (if it fits).

local i = 42        -- integer
local f = 42.0      -- float
local h = 0xFF      -- integer (hex)
local e = 1e2       -- float (scientific)

-- TODO: Predict the results of type() for each.
assert(type(i) == TODO)
assert(type(f) == TODO)
assert(type(h) == TODO)
assert(type(e) == TODO)

-- Integer and float with the same value are equal...
assert(42 == 42.0)
-- ...but they may have different types.
assert(type(42) ~= type(42.0))

-- Division always produces a float in Lua 5.5
local result = 10 / 4
assert(type(result) == TODO)
assert(result == TODO)

-- Floor division (//) produces an integer
local floor_result = 10 // 4
assert(type(floor_result) == TODO)
assert(floor_result == TODO)
