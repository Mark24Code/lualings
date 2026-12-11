-- Exercise 15: Assignment Evaluation Order
-- 练习 15：赋值求值顺序
-- In a multiple assignment, all right-hand expressions are evaluated
-- 在多重赋值中，所有右侧表达式都会被求值
-- BEFORE any assignment takes place.
-- 在任何赋值发生之前。

local i = 3
local a = {}
a[1] = 10
a[2] = 20
a[3] = 30

-- This sets a[3] to 20, NOT a[4] to 20.
-- 这会把 a[3] 设为 20，而不是把 a[4] 设为 20。
-- The i in a[i] is evaluated (to 3) before i becomes 4.
-- a[i] 中的 i 会在 i 变成 4 之前先求值（得到 3）。
i, a[i] = i + 1, 20

assert(i == TODO)
assert(a[3] == TODO)
assert(a[4] == TODO)

-- Circular assignment
-- 循环赋值
local x, y, z = 1, 2, 3
x, y, z = y, z, x

assert(x == TODO)
assert(y == TODO)
assert(z == TODO)
