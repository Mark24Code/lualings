-- Exercise 36: String Library Functions
-- 练习 36：字符串库函数
-- Lua's string library provides functions for manipulation.
-- Lua 的字符串库提供了用于操作的函数。

local s = "Hello, World!"

-- Length
-- 长度
assert(#s == TODO)

-- Case conversion
-- 大小写转换
assert(string.lower(s) == TODO)
assert(string.upper(s) == TODO)

-- Substring extraction
-- 子串提取
assert(string.sub(s, 1, 5) == TODO)    -- "Hello" / 结果为 "Hello"
assert(string.sub(s, -6, -2) == TODO)   -- "orld!" / 结果为 "orld!"

-- Finding a substring
-- 查找子串
local start_pos = string.find(s, "World")
assert(start_pos == TODO)

-- Replacing
-- 替换
assert(string.gsub(s, "World", "Lua") == TODO)

-- Repetition
-- 重复
assert(string.rep("ha", 3) == TODO)

-- Reversal
-- 反转
assert(string.reverse("abc") == TODO)

-- Formatting
-- 格式化
assert(string.format("x=%d, y=%.2f", 1, 3.14) == TODO)

-- Byte values
-- 字节值
assert(string.byte("A") == TODO)    -- ASCII 65 / 即 ASCII 码 65
assert(string.char(65) == TODO)     -- "A" / 结果为 "A"
