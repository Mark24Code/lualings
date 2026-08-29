-- Exercise 13: Table References and Mutation
-- Tables are objects: variables hold references, not copies.
-- Two variables can point to the same table.

local original = {1, 2, 3}
local ref = original

-- Modifying through one reference affects the other.
ref[1] = 99
assert(original[1] == TODO)

-- Assignment of tables copies the reference, not the data.
local a = {10}
local b = a
b[1] = 20
assert(a[1] == TODO)

-- But creating a new table is independent.
local c = {10}
local d = {10}
assert(c == d == TODO)  -- different objects!
assert(c[1] == d[1])    -- but same contents

-- Functions are also objects
local function foo() return 42 end
local bar = foo
assert(foo == bar)
bar = function() return 99 end
assert(foo() == TODO)
assert(bar() == TODO)
