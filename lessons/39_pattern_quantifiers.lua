-- Exercise 39: Lua 5.5 — String Pattern Quantifiers
-- Lua patterns use +, -, *, ? as quantifiers (not * or + like regex).

local s = "abc abc abc"

-- + means one or more (greedy)
local match = string.match(s, "%a+")
assert(match == TODO)

-- - means zero or more (lazy/non-greedy)
local match2 = string.match(s, "%a-")
assert(match2 == TODO)

-- * means zero or more (greedy) — same as - but different semantics
local match3 = string.match(s, "%a*")
assert(match3 == TODO)

-- ? means zero or one (optional)
local match4 = string.match("abc", "%a?%a?")
assert(match4 == TODO)

-- Captures with quantifiers
local year, month, day = string.match("2024-01-15", "(%d+)-(%d+)-(%d+)")
assert(year == TODO)
assert(month == TODO)
assert(day == TODO)

-- Lazy quantifier with captures
local first_word = string.match("hello world foo", "(.-)%s")
assert(first_word == TODO)

-- Greedy quantifier with captures
local last_word = string.match("hello world foo", "(%S+)%s*$")
assert(last_word == TODO)
