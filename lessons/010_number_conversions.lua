-- Exercise 10: Lua 5.5 — Number Conversions and Precision
-- Lua 5.5 handles number-to-string conversions carefully.

-- tostring for integers vs floats
assert(tostring(42) == TODO)
assert(tostring(42.0) == TODO)
assert(tostring(0.1 + 0.2) == TODO)  -- floating-point precision

-- tonumber with base conversion
assert(tonumber("255", 10) == TODO)
assert(tonumber("FF", 16) == TODO)
assert(tonumber("101", 2) == TODO)

-- tonumber with different bases
assert(tonumber("10", 8) == TODO)   -- octal
assert(tonumber("10", 16) == TODO)  -- hex

-- String-to-number is strict
assert(tonumber("") == TODO)
assert(tonumber("  42  ") == TODO)
assert(tonumber("42abc") == TODO)

-- Implicit coercion in concatenation
local result = "Answer: " .. 42
assert(result == TODO)

-- But tonumber is needed for mixed operations
local sum = 1 + tonumber("2")
assert(sum == TODO)
