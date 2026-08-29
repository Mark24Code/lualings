-- Exercise 08: Multiple Assignment
-- Lua supports assigning multiple values in one statement.

-- Simple multiple assignment
local a, b, c = 1, 2, 3
assert(a == TODO)
assert(b == TODO)
assert(c == TODO)

-- Fewer values than variables: extra variables get nil
local x, y, z = 1
assert(x == TODO)
assert(y == TODO)
assert(z == TODO)

-- More values than variables: extra values are discarded
local p, q = 1, 2, 3
assert(p == TODO)
assert(q == TODO)

-- Swapping values without a temporary variable
local m, n = 10, 20
m, n = n, m
assert(m == TODO)
assert(n == TODO)
