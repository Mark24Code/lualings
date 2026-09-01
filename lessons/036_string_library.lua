-- Exercise 36: String Library Functions
-- Lua's string library provides functions for manipulation.

local s = "Hello, World!"

-- Length
assert(#s == TODO)

-- Case conversion
assert(string.lower(s) == TODO)
assert(string.upper(s) == TODO)

-- Substring extraction
assert(string.sub(s, 1, 5) == TODO)    -- "Hello"
assert(string.sub(s, -6, -2) == TODO)   -- "orld!"

-- Finding a substring
local start_pos = string.find(s, "World")
assert(start_pos == TODO)

-- Replacing
assert(string.gsub(s, "World", "Lua") == TODO)

-- Repetition
assert(string.rep("ha", 3) == TODO)

-- Reversal
assert(string.reverse("abc") == TODO)

-- Formatting
assert(string.format("x=%d, y=%.2f", 1, 3.14) == TODO)

-- Byte values
assert(string.byte("A") == TODO)    -- ASCII 65
assert(string.char(65) == TODO)     -- "A"
