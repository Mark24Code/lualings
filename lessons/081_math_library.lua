-- Exercise 81: Standard Library — math
-- 练习 81：标准库 — math
-- Lua's math library provides common mathematical functions.
-- Lua 的 math 库提供常用的数学函数。

-- Constants
-- 常量
assert(math.pi == TODO)
assert(math.huge == TODO)
assert(math.maxinteger > TODO)

-- Basic operations
-- 基本运算
assert(math.abs(-5) == TODO)
assert(math.max(1, 5, 3) == TODO)
assert(math.min(1, 5, 3) == TODO)

-- Rounding
-- 取整
assert(math.floor(3.7) == TODO)
assert(math.ceil(3.2) == TODO)

-- Trigonometry (result in radians)
-- 三角函数（结果以弧度为单位）
local sin_val = math.sin(math.pi / 2)
assert(sin_val == TODO)

-- Logarithms and exponents
-- 对数与指数
assert(math.log(1) == TODO)
assert(math.exp(0) == TODO)

-- Random numbers
-- 随机数
math.randomseed(os.time())
local r = math.random()
assert(type(r) == TODO)
assert(r >= TODO and r <= TODO)

-- Integer checks (Lua 5.3+)
-- 整数检查（Lua 5.3+）
assert(math.type(42) == TODO)
assert(math.type(3.14) == TODO)
