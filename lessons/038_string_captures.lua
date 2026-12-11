-- Exercise 38: String Captures
-- 练习 38：字符串捕获
-- Captures in Lua patterns extract substrings using parentheses.
-- 模式中的括号会提取子串。
-- %0 or no capture returns the entire match.
-- %0 或不使用捕获时返回整个匹配。

-- Simple captures with string.match
-- 使用 string.match 进行简单捕获
local name, age = string.match("name: Alice, age: 30", "name: (%a+), age: (%d+)")
assert(name == TODO)
assert(age == TODO)

-- Numeric captures with string.find
-- 使用 string.find 进行数值捕获
local s = "Price: $12.50"
local _, _, dollars, cents = string.find(s, "%$(%d+)%.(%d+)")
assert(dollars == TODO)
assert(cents == TODO)

-- Captures with gsub
-- 使用 gsub 进行捕获
local result = string.gsub("hello world", "(%a+)", "[%1]")
assert(result == TODO)

-- %0 captures the whole match
-- %0 捕获整个匹配
local result2 = string.gsub("abc 123 def 456", "(%d+)", "[%0]")
assert(result2 == TODO)

-- Nested captures
-- 嵌套捕获
local s2 = "(hello(world))"
local outer, inner = string.match(s2, "%((.+)%((.+)%)%)")
assert(outer == TODO)
assert(inner == TODO)
