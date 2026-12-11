-- Exercise 27: Multiple Return Values
-- 练习 27：多重返回值
-- A function can return multiple values.
-- 函数可以返回多个值。
-- How many are kept depends on context.
-- 保留多少个值取决于上下文。

local function get_position()
    return 10, 20, 30
end

-- In a direct assignment: all values are kept
-- 在直接赋值中：所有值都会被保留
local x, y, z = get_position()
assert(x == TODO)
assert(y == TODO)
assert(z == TODO)

-- Fewer variables: only the first N values are kept
-- 变量较少时：只保留前 N 个值
local a, b = get_position()
assert(a == TODO)
assert(b == TODO)

-- As arguments to another function: all values are passed
-- 作为另一个函数的实参时：所有值都会被传递
-- (unless it's the last expression in the list)
-- （除非它是列表中的最后一个表达式）
local function use_two(m, n)
    return m + n
end
assert(use_two(get_position()) == TODO)

-- In a table constructor: all values are kept
-- 在表构造式中：所有值都会被保留
local t = {get_position()}
assert(t[1] == TODO)
assert(t[2] == TODO)
assert(t[3] == TODO)
