-- Exercise 43: Lua 5.5 — string.sub Patterns
-- 练习 43：Lua 5.5 — string.sub 模式
-- Advanced substring operations with string.sub.
-- 使用 string.sub 进行高级子串操作。

local s = "Hello, World!"

-- Negative indices count from the end
-- 负数索引从末尾开始计数
assert(string.sub(s, -6) == TODO)      -- "World!" / 结果为 "World!"
assert(string.sub(s, 1, -8) == TODO)   -- "Hello," / 结果为 "Hello,"

-- Extracting file extension
-- 提取文件扩展名
local filename = "document.lua"
local dot_pos = string.find(filename, "%.")
assert(dot_pos == TODO)
assert(string.sub(filename, dot_pos + 1) == TODO)

-- Trimming whitespace
-- 去除首尾空白
local function trim(str)
    return str:match("^%s*(.-)%s*$")
end
assert(trim("  hello  ") == TODO)
assert(trim("no spaces") == TODO)

-- Building a string from parts using table.concat
-- 使用 table.concat 从各部分拼接字符串
local parts = {}
for i = 1, 5 do
    parts[i] = string.format("%02d", i)
end
assert(table.concat(parts, ":") == TODO)
