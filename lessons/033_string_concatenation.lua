-- Exercise 33: String Concatenation
-- The .. operator concatenates strings (and coerces numbers to strings).

-- Basic concatenation
assert("hello" .. " " .. "world" == TODO)

-- Number coercion
assert("answer is " .. 42 == TODO)
assert(1 + tonumber("2") == TODO)  -- tonumber first

-- String length with #
assert(#"hello world" == TODO)

-- Concatenation creates a NEW string (strings are immutable)
local s = "hello"
local t = s .. " world"
assert(s == TODO)   -- unchanged
assert(t == TODO)

-- Repeated concatenation can be slow for large strings
-- (each .. creates a new string)
local parts = {}
for i = 1, 5 do
    parts[#parts + 1] = tostring(i)
end
assert(table.concat(parts, "-") == TODO)
