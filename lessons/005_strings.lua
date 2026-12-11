-- Exercise 05: Strings
-- 练习 05：字符串
-- Strings are immutable sequences of bytes in Lua.
-- 在 Lua 中，字符串是不可变的字节序列。
-- They can be delimited by single quotes, double quotes, or long brackets.
-- 它们可以用单引号、双引号或长括号分隔。

local s1 = 'hello'
local s2 = "hello"
local s3 = [[hello]]

-- These all create the same string.
-- 这些都创建相同的字符串。
assert(s1 == s2)
assert(s2 == s3)

-- TODO: Predict the values of these expressions.
-- TODO：预测这些表达式的值。
assert(#s1 == 5)          -- length of "hello" / "hello" 的长度
assert("hello" .. " world" == "hello world")  -- concatenation / 拼接
assert(string.rep("ha", 3) == "hahaha")  -- repetition / 重复
assert(string.upper("hello") == "HELLO") -- uppercase / 转为大写
assert(string.sub("hello", 2, 4) == "ell") -- substring / 子串

-- Strings are immutable — operations return NEW strings.
-- 字符串不可变——操作会返回新的字符串。
local original = "hello"
local modified = string.upper(original)
assert(original == "hello")   -- still lowercase? / 仍然是全小写？
assert(modified == "HELLO")   -- uppercased / 已转为大写
