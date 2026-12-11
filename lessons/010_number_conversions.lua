-- Exercise 10: Lua 5.5 — Number Conversions and Precision
-- 练习 10：Lua 5.5——数值转换与精度
-- Lua 5.5 handles number-to-string conversions carefully.
-- Lua 5.5 会仔细处理数值到字符串的转换。

-- tostring for integers vs floats
-- 整数与浮点数的 tostring
assert(tostring(42) == TODO)
assert(tostring(42.0) == TODO)
assert(tostring(0.1 + 0.2) == TODO)  -- floating-point precision / 浮点精度

-- tonumber with base conversion
-- 带进制转换的 tonumber
assert(tonumber("255", 10) == TODO)
assert(tonumber("FF", 16) == TODO)
assert(tonumber("101", 2) == TODO)

-- tonumber with different bases
-- 使用不同进制的 tonumber
assert(tonumber("10", 8) == TODO)   -- octal / 八进制
assert(tonumber("10", 16) == TODO)  -- hex / 十六进制

-- String-to-number is strict
-- 字符串到数值的转换是严格的
assert(tonumber("") == TODO)
assert(tonumber("  42  ") == TODO)
assert(tonumber("42abc") == TODO)

-- Implicit coercion in concatenation
-- 拼接中的隐式强制转换
local result = "Answer: " .. 42
assert(result == TODO)

-- But tonumber is needed for mixed operations
-- 但混合运算需要 tonumber
local sum = 1 + tonumber("2")
assert(sum == TODO)
