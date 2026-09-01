-- Exercise 15: Assignment Evaluation Order
-- In a multiple assignment, all right-hand expressions are evaluated
-- BEFORE any assignment takes place.

local i = 3
local a = {}
a[1] = 10
a[2] = 20
a[3] = 30

-- This sets a[3] to 20, NOT a[4] to 20.
-- The i in a[i] is evaluated (to 3) before i becomes 4.
i, a[i] = i + 1, 20

assert(i == TODO)
assert(a[3] == TODO)
assert(a[4] == TODO)

-- Circular assignment
local x, y, z = 1, 2, 3
x, y, z = y, z, x

assert(x == TODO)
assert(y == TODO)
assert(z == TODO)
