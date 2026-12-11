-- Exercise 07: Lua 5.5 — Bitwise Operators
-- 练习 07：Lua 5.5——位运算
-- Lua 5.3+ supports bitwise operators on integers.
-- Lua 5.3+ 支持对整数进行位运算。

local a = 0xFF   -- 255 / 十进制 255
local b = 0x0F   -- 15 / 十进制 15

-- Bitwise AND (&)
-- 按位与（&）
assert((a & b) == 15)

-- Bitwise OR (|)
-- 按位或（|）
assert((a | b) == 255)

-- Bitwise XOR (~)
-- 按位异或（~）
assert((a ~ b) == 240)

-- Bitwise NOT (~) — unary
-- 按位非（~）——一元运算符
assert((~0) == -1)
assert((~(-1)) == 0)

-- Shifts
-- 移位
assert((1 << 4) == 16)   -- left shift / 左移
assert((256 >> 4) == 16) -- right shift / 右移

-- These only work on integers (not floats like 1.5)
-- 这些运算符仅适用于整数（不适用于 1.5 这样的浮点数）
-- (Using them on floats would raise an error)
-- （对浮点数使用它们会引发错误）

-- Practical use: extracting bits
-- 实际用途：提取位
local color = 0xFF8800
local r = (color >> 16) & 0xFF
local g = (color >> 8) & 0xFF
local b = color & 0xFF
assert(r == 255)
assert(g == 136)
assert(b == 0)
