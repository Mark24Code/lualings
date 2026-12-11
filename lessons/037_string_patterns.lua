-- Exercise 37: String Patterns
-- 练习 37：字符串模式
-- Lua patterns are NOT regular expressions — they have different syntax.
-- Lua 模式不是正则表达式——它们的语法不同。

local s = "the date is 2024-01-15"

-- Basic pattern matching with string.find
-- 使用 string.find 进行基本模式匹配
local start, finish = string.find(s, "%d%d%d%d")
assert(start == TODO)
assert(finish == TODO)

-- Captures with string.find
-- 使用 string.find 进行捕获
local year, month, day = string.find(s, "(%d+)-(%d+)-(%d+)")
assert(year == TODO)
assert(month == TODO)
assert(day == TODO)

-- string.match returns the first match
-- string.match 返回第一个匹配项
local matched = string.match(s, "%d+-%d+-%d+")
assert(matched == TODO)

-- string.gsub replaces all matches
-- string.gsub 替换所有匹配项
local result = string.gsub(s, "%d", "#")
assert(result == TODO)

-- Pattern classes:
-- 模式字符类：
-- %d = digit, %a = alpha, %s = space, %w = alphanumeric
-- %d = 数字，%a = 字母，%s = 空白，%w = 字母数字
local digits_only = string.gsub("abc123def456", "%a", "")
assert(digits_only == TODO)

-- Anchors: ^ = start, $ = end
-- 锚点：^ = 开头，$ = 结尾
assert(string.match("hello123", "^%a+%d+$") == TODO)
assert(string.match("123hello", "^%a+") == TODO)
