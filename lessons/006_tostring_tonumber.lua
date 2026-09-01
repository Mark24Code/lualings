-- Exercise 06: tostring() and tonumber()
-- These functions convert between types.
-- tostring() converts any value to a string.
-- tonumber() converts a string (or number) to a number.

-- tostring()
assert(tostring(42) == TODO)
assert(tostring(true) == TODO)
assert(tostring(nil) == TODO)
assert(tostring(3.14) == TODO)

-- tonumber()
assert(tonumber("42") == TODO)
assert(tonumber("3.14") == TODO)
assert(tonumber("0xFF") == TODO)    -- hex
assert(tonumber("1e3") == TODO)     -- scientific

-- tonumber returns nil for invalid input
assert(tonumber("hello") == TODO)
assert(tonumber("") == TODO)
assert(tonumber("12abc") == TODO)

-- Converting a number to string and back
local n = 42
local s = tostring(n)
local back = tonumber(s)
assert(type(s) == TODO)
assert(back == TODO)
