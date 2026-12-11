-- Exercise 04: Numbers — Integers and Floats
-- 练习 04：数值——整数与浮点数
-- Lua 5.5 has two numeric subtypes: integer and float.
-- Lua 5.5 有两种数值子类型：整数和浮点数。
-- type() returns "number" for all numeric values.
-- 对于所有数值，type() 都返回 "number"。
-- math.type() returns the numeric subtype: "integer" or "float".
-- math.type() 返回数值子类型："integer" 或 "float"。

local i = 42        -- integer / 整数
local f = 42.0      -- float / 浮点数
local h = 0xFF      -- integer (hex) / 整数（十六进制）
local e = 1e2       -- float (scientific) / 浮点数（科学计数法）

-- type() always returns "number" for any numeric value.
-- 对于任何数值，type() 总是返回 "number"。
assert(type(i) == "number")
assert(type(f) == "number")
assert(type(h) == "number")
assert(type(e) == "number")

-- TODO: Use math.type() to check the numeric subtype.
-- TODO：使用 math.type() 检查数值子类型。
assert(math.type(i) == "integer")
assert(math.type(f) == "float")
assert(math.type(h) == "integer")
assert(math.type(e) == "float")

-- Integer and float with the same value are equal...
-- 值相同的整数和浮点数相等……
assert(42 == 42.0)
-- ...but they have different numeric subtypes.
-- ……但它们的数值子类型不同。
assert(math.type(42) ~= math.type(42.0))

-- Division always produces a float in Lua 5.5
-- 在 Lua 5.5 中，除法总是产生浮点数
local result = 10 / 4
assert(math.type(result) == "float")
assert(result == 2.5 )

-- Floor division (//) produces an integer
-- 向下取整除法（//）产生整数
local floor_result = 10 // 4
assert(math.type(floor_result) == "integer")
assert(floor_result == 2)
