-- Exercise 14: Equality and Identity
-- 练习 14：相等性与同一性
-- Lua has == (equal) and ~= (not equal).
-- Lua 有 ==（相等）和 ~=（不相等）。
-- For tables and functions, == tests identity (same reference), not content.
-- 对于表和函数，== 测试的是同一性（同一引用），而不是内容。

local a = {1, 2, 3}
local b = {1, 2, 3}
local c = a

-- Two tables with the same contents are NOT equal.
-- 内容相同的两个表并不相等。
assert(a == b == false)

-- c points to the same table as a.
-- c 指向与 a 相同的表。
assert(a == c == true)

-- Functions follow the same rule.
-- 函数遵循同样的规则。
local function f() return 1 end
local function g() return 1 end
local h = f

assert(f == g == false)
assert(f == h == true)

-- Numbers and strings use value equality.
-- 数值和字符串使用值相等性。
assert(1 == 1.0 == true)       -- same numeric value / 数值相同
assert("1" == 1 == false)       -- different types / 类型不同
assert("hello" == "hello" == true)
