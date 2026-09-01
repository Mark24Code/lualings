-- Exercise 01: Values and Types
-- Lua is dynamically typed: values have types, not variables.
-- Use type() to discover a value's type.

local x = 42
local y = "hello"
local z = true
local w = nil

-- TODO: Fill in the correct type strings returned by type()
local t1 = type(x) -- What type is 42?
local t2 = type(y) -- What type is "hello"?
local t3 = type(z) -- What type is true?
local t4 = type(w) -- What type is nil?
local t5 = type(print) -- What type is print?
local t6 = type({}) -- What type is an empty table?

assert(t1 == TODO)
assert(t2 == TODO)
assert(t3 == TODO)
assert(t4 == TODO)
assert(t5 == TODO)
assert(t6 == TODO)
