-- Exercise 06: tostring() and tonumber()
-- 练习 06：tostring() 与 tonumber()
-- These functions convert between types.
-- 这些函数在类型之间进行转换。
-- tostring() converts any value to a string.
-- tostring() 将任意值转换为字符串。
-- tonumber() converts a string (or number) to a number.
-- tonumber() 将字符串（或数值）转换为数值。

-- tostring()
-- tostring() 函数
assert(tostring(42) == "42")
assert(tostring(true) == "true")
assert(tostring(nil) == "nil")
assert(tostring(3.14) == "3.14")

-- tonumber()
-- tonumber() 函数
assert(tonumber("42") == 42)
assert(tonumber("3.14") == 3.14)
assert(tonumber("0xFF") == 0xFF)    -- hex / 十六进制
assert(tonumber("1e3") == 1e3)     -- scientific / 科学计数法

-- tonumber returns nil for invalid input
-- 对于无效输入，tonumber 返回 nil
assert(tonumber("hello") == nil)
assert(tonumber("") == nil)
assert(tonumber("12abc") == nil)

-- Converting a number to string and back
-- 将数值转换为字符串再转换回来
local n = 42
local s = tostring(n)
local back = tonumber(s)
assert(type(s) == "string")
assert(back == 42)
