-- Exercise 07: Equality and Identity
-- Lua has == (equal) and ~= (not equal).
-- For tables and functions, == tests identity (same reference), not content.

local a = {1, 2, 3}
local b = {1, 2, 3}
local c = a

-- Two tables with the same contents are NOT equal.
assert(a == b == TODO)

-- c points to the same table as a.
assert(a == c == TODO)

-- Functions follow the same rule.
local function f() return 1 end
local function g() return 1 end
local h = f

assert(f == g == TODO)
assert(f == h == TODO)

-- Numbers and strings use value equality.
assert(1 == 1.0 == TODO)       -- same numeric value
assert("1" == 1 == TODO)       -- different types
assert("hello" == "hello" == TODO)
