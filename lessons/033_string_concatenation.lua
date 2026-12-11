-- Exercise 33: String Concatenation
-- 练习 33：字符串拼接
-- The .. operator concatenates strings (and coerces numbers to strings).
-- .. 运算符拼接字符串（并将数值转换为字符串）。

-- Basic concatenation
-- 基本拼接
assert("hello" .. " " .. "world" == TODO)

-- Number coercion
-- 数值转换
assert("answer is " .. 42 == TODO)
assert(1 + tonumber("2") == TODO)  -- tonumber first / 先使用 tonumber

-- String length with #
-- 使用 # 获取字符串长度
assert(#"hello world" == TODO)

-- Concatenation creates a NEW string (strings are immutable)
-- 拼接会创建一个新字符串（字符串不可变）
local s = "hello"
local t = s .. " world"
assert(s == TODO)   -- unchanged / 未改变
assert(t == TODO)

-- Repeated concatenation can be slow for large strings
-- 对大型字符串反复拼接可能会很慢
-- (each .. creates a new string)
-- （每次 .. 都会创建一个新字符串）
local parts = {}
for i = 1, 5 do
    parts[#parts + 1] = tostring(i)
end
assert(table.concat(parts, "-") == TODO)
