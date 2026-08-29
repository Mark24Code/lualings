-- Exercise 61: Standard Library — math
-- Lua's math library provides common mathematical functions.

-- Constants
assert(math.pi == TODO)
assert(math.huge == TODO)
assert(math.maxinteger > TODO)

-- Basic operations
assert(math.abs(-5) == TODO)
assert(math.max(1, 5, 3) == TODO)
assert(math.min(1, 5, 3) == TODO)

-- Rounding
assert(math.floor(3.7) == TODO)
assert(math.ceil(3.2) == TODO)

-- Trigonometry (result in radians)
local sin_val = math.sin(math.pi / 2)
assert(sin_val == TODO)

-- Logarithms and exponents
assert(math.log(1) == TODO)
assert(math.exp(0) == TODO)

-- Random numbers
math.randomseed(os.time())
local r = math.random()
assert(type(r) == TODO)
assert(r >= TODO and r <= TODO)

-- Integer checks in Lua 5.5
assert(math.type(42) == TODO)
assert(math.type(3.14) == TODO)
