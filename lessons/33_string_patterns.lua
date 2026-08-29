-- Exercise 33: String Patterns
-- Lua patterns are NOT regular expressions — they have different syntax.

local s = "the date is 2024-01-15"

-- Basic pattern matching with string.find
local start, finish = string.find(s, "%d%d%d%d")
assert(start == TODO)
assert(finish == TODO)

-- Captures with string.find
local year, month, day = string.find(s, "(%d+)-(%d+)-(%d+)")
assert(year == TODO)
assert(month == TODO)
assert(day == TODO)

-- string.match returns the first match
local matched = string.match(s, "%d+-%d+-%d+")
assert(matched == TODO)

-- string.gsub replaces all matches
local result = string.gsub(s, "%d", "#")
assert(result == TODO)

-- Pattern classes:
-- %d = digit, %a = alpha, %s = space, %w = alphanumeric
local digits_only = string.gsub("abc123def456", "%a", "")
assert(digits_only == TODO)

-- Anchors: ^ = start, $ = end
assert(string.match("hello123", "^%a+%d+$") == TODO)
assert(string.match("123hello", "^%a+") == TODO)
