-- Exercise 04: Numbers — Integers and Floats
-- Lua 5.5 has two numeric subtypes: integer and float.
-- type() returns "number" for all numeric values.
-- math.type() returns the numeric subtype: "integer" or "float".

local i = 42        -- integer
local f = 42.0      -- float
local h = 0xFF      -- integer (hex)
local e = 1e2       -- float (scientific)

-- type() always returns "number" for any numeric value.
assert(type(i) == "number")
assert(type(f) == "number")
assert(type(h) == "number")
assert(type(e) == "number")

-- TODO: Use math.type() to check the numeric subtype.
assert(math.type(i) == "TODO")
assert(math.type(f) == "TODO")
assert(math.type(h) == "TODO")
assert(math.type(e) == "TODO")

-- Integer and float with the same value are equal...
assert(42 == 42.0)
-- ...but they have different numeric subtypes.
assert(math.type(42) ~= math.type(42.0))

-- Division always produces a float in Lua 5.5
local result = 10 / 4
assert(math.type(result) == "TODO")
assert(result == "TODO")

-- Floor division (//) produces an integer
local floor_result = 10 // 4
assert(math.type(floor_result) == "TODO")
assert(floor_result == "TODO")
