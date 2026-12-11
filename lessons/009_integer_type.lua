-- Exercise 09: Integer Conversions and Overflow
-- 练习 09：整数转换与溢出
-- Lua 5.5 provides math.tointeger() for explicit integer conversion
-- Lua 5.5 提供 math.tointeger() 用于显式转换为整数
-- and has well-defined integer overflow behavior.
-- 并具有明确定义的整数溢出行为。

-- math.tointeger converts a value to an integer if possible
-- 如果可以，math.tointeger 会将值转换为整数
assert(math.tointeger(42.0) == 42)     -- float with integer value / 具有整数值的浮点数
assert(math.tointeger(42.5) == nil)     -- nil: not integer-valued / nil：不是整数值
assert(math.tointeger("42") == 42)     -- string that looks like integer / 看起来像整数的字符串
assert(math.tointeger("3.14") == nil)   -- nil: not integer-valued / nil：不是整数值

-- Integer overflow wraps around (two's complement)
-- 整数溢出会回绕（二进制补码）
assert(math.maxinteger + 1 == math.mininteger)      -- wraps to mininteger / 回绕到 mininteger
assert(math.mininteger - 1 == math.maxinteger)      -- wraps to maxinteger / 回绕到 maxinteger

-- Integer vs float arithmetic precision
-- 整数与浮点数的运算精度
local int_result = 1 + 2  -- integer arithmetic / 整数运算
local float_result = 1.0 + 2.0  -- float arithmetic / 浮点运算
assert(type(int_result) == "number")
assert(type(float_result) == "number")

-- Large integers maintain precision
-- 大整数保持精度
local big = 2^53  -- exact in 64-bit integer / 在 64 位整数中精确表示
assert(big == 9007199254740992.0)
assert(big + 1 == big)  -- lost precision! / 丢失精度！
