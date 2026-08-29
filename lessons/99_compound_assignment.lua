-- Exercise 99: Lua 5.5 — Assignment Patterns
-- Lua supports multiple assignment and various assignment patterns.

local x = 10

-- Basic assignment
x = x + 5
assert(x == TODO)

x = x - 3
assert(x == TODO)

x = x * 2
assert(x == TODO)

x = x / 4
assert(x == TODO)

-- Floor division assignment
x = x // 2
assert(x == TODO)

-- Modulo assignment
x = x % 3
assert(x == TODO)

-- Power assignment
x = x ^ 2
assert(x == TODO)

-- Bitwise operations via explicit assignment
local bits = 0xFF
bits = bits & 0x0F
assert(bits == TODO)

bits = bits | 0xF0
assert(bits == TODO)

-- String concatenation assignment
local s = "hello"
s = s .. " world"
assert(s == TODO)

-- Multiple assignment
local a, b, c = 1, 2, 3
assert(a == TODO)
assert(b == TODO)
assert(c == TODO)

-- Swapping values
a, b = b, a
assert(a == TODO)
assert(b == TODO)

-- These work on table fields too
local t = { count = 0 }
t.count = t.count + 1
t.count = t.count + 1
t.count = t.count + 1
assert(t.count == TODO)
