-- Exercise 08: Lua 5.5 — Integer Division and Floor Division
-- 练习 08：Lua 5.5——整除与向下取整除法
-- Lua 5.3+ has integer division (//) and modulo (%) with integer semantics.
-- Lua 5.3+ 具有整数语义的整除（//）和取模（%）。

-- Floor division (//) always produces an integer
-- 向下取整除法（//）总是产生整数
assert(7 // 2 == 3)
assert(10 // 3 == 3)
assert(-7 // 2 == -4)

-- Regular division (/) produces a float
-- 普通除法（/）产生浮点数
assert(7 / 2 == 3.5)
assert(type(7 / 2) == "number")
assert(type(7 // 2) == "number")

-- Modulo (%) follows integer semantics
-- 取模（%）遵循整数语义
assert(10 % 3 == 1)
assert(-10 % 3 == 2)
assert(10 % -3 == -2)

-- Integer overflow wraps around (two's complement)
-- 整数溢出会回绕（二进制补码）
local max = math.maxinteger
assert(max + 1 == math.mininteger)  -- wraps to mininteger / 回绕到 mininteger

-- Integer vs float coercion
-- 整数与浮点数的强制转换
local x = 5      -- integer / 整数
local y = 2.0    -- float / 浮点数
local z = 2.5  -- float division / 浮点除法
assert(type(z) == "number")
assert(z == 2.5)

local w = x // y  -- floor division / 向下取整除法
assert(type(w) == "number")
assert(w == 2)
