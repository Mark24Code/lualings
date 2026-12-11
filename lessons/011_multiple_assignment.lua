-- Exercise 11: Multiple Assignment
-- 练习 11：多重赋值
-- Lua supports assigning multiple values in one statement.
-- Lua 支持在一条语句中赋值多个值。

-- Simple multiple assignment
-- 简单的多重赋值
local a, b, c = 1, 2, 3
assert(a == TODO)
assert(b == TODO)
assert(c == TODO)

-- Fewer values than variables: extra variables get nil
-- 值少于变量：多余的变量得到 nil
local x, y, z = 1
assert(x == TODO)
assert(y == TODO)
assert(z == TODO)

-- More values than variables: extra values are discarded
-- 值多于变量：多余的值被丢弃
local p, q = 1, 2, 3
assert(p == TODO)
assert(q == TODO)

-- Swapping values without a temporary variable
-- 不使用临时变量交换值
local m, n = 10, 20
m, n = n, m
assert(m == TODO)
assert(n == TODO)
