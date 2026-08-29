-- Exercise 73: Lua 5.5 — Bitwise Operators
-- Lua 5.3+ supports bitwise operators on integers.

local a = 0xFF   -- 255
local b = 0x0F   -- 15

-- Bitwise AND (&)
assert((a & b) == TODO)

-- Bitwise OR (|)
assert((a | b) == TODO)

-- Bitwise XOR (~)
assert((a ~ b) == TODO)

-- Bitwise NOT (~) — unary
assert((~0) == TODO)
assert((~(-1)) == TODO)

-- Shifts
assert((1 << 4) == TODO)   -- left shift
assert((256 >> 4) == TODO) -- right shift

-- These only work on integers
local ok, err = pcall(function()
    return 1.5 & 2.5
end)
assert(ok == TODO)  -- error: operands must be integers

-- Practical use: extracting bits
local color = 0xFF8800
local r = (color >> 16) & 0xFF
local g = (color >> 8) & 0xFF
local b = color & 0xFF
assert(r == TODO)
assert(g == TODO)
assert(b == TODO)
