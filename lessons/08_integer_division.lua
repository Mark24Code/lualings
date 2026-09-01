-- Exercise 08: Lua 5.5 — Integer Division and Floor Division
-- Lua 5.3+ has integer division (//) and modulo (%) with integer semantics.

-- Floor division (//) always produces an integer
assert(7 // 2 == TODO)
assert(10 // 3 == TODO)
assert(-7 // 2 == TODO)

-- Regular division (/) produces a float
assert(7 / 2 == TODO)
assert(type(7 / 2) == TODO)
assert(type(7 // 2) == TODO)

-- Modulo (%) follows integer semantics
assert(10 % 3 == TODO)
assert(-10 % 3 == TODO)
assert(10 % -3 == TODO)

-- Integer overflow wraps around (two's complement)
local max = math.maxinteger
assert(max + 1 == TODO)  -- wraps to mininteger

-- Integer vs float coercion
local x = 5      -- integer
local y = 2.0    -- float
local z = x / y  -- float division
assert(type(z) == TODO)
assert(z == TODO)

local w = x // y  -- floor division
assert(type(w) == TODO)
assert(w == TODO)
