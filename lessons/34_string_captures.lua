-- Exercise 34: String Captures
-- Captures in Lua patterns extract substrings using parentheses.
-- %0 or no capture returns the entire match.

-- Simple captures with string.match
local name, age = string.match("name: Alice, age: 30", "name: (%a+), age: (%d+)")
assert(name == TODO)
assert(age == TODO)

-- Numeric captures with string.find
local s = "Price: $12.50"
local _, _, dollars, cents = string.find(s, "%$(%d+)%.(%d+)")
assert(dollars == TODO)
assert(cents == TODO)

-- Captures with gsub
local result = string.gsub("hello world", "(%a+)", "[%1]")
assert(result == TODO)

-- %0 captures the whole match
local result2 = string.gsub("abc 123 def 456", "(%d+)", "[%0]")
assert(result2 == TODO)

-- Nested captures
local s2 = "(hello(world))"
local outer, inner = string.match(s2, "%((.+)%((.+)%)%)")
assert(outer == TODO)
assert(inner == TODO)
