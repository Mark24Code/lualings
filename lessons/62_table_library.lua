-- Exercise 62: Standard Library — table
-- Lua's table library provides functions for manipulating tables.

-- table.insert adds elements to an array
local t = {1, 2, 3}
table.insert(t, 4)
assert(#t == TODO)
assert(t[4] == TODO)

-- table.insert at a position
table.insert(t, 2, 99)
assert(t[2] == TODO)
assert(t[4] == TODO)

-- table.remove removes and returns an element
local removed = table.remove(t)
assert(removed == TODO)
assert(#t == TODO)

-- table.remove at a position
local removed2 = table.remove(t, 1)
assert(removed2 == TODO)

-- table.sort sorts in-place
local nums = {5, 3, 1, 4, 2}
table.sort(nums)
assert(nums[1] == TODO)
assert(nums[5] == TODO)

-- table.sort with custom comparator (descending)
table.sort(nums, function(a, b) return a > b end)
assert(nums[1] == TODO)

-- table.concat concatenates array elements
local parts = {"a", "b", "c"}
assert(table.concat(parts) == TODO)
assert(table.concat(parts, "-") == TODO)

-- table.pack / table.unpack
local packed = table.pack(1, 2, 3)
assert(packed.n == TODO)
assert(packed[1] == TODO)

local a, b, c = table.unpack(packed)
assert(a == TODO)
assert(c == TODO)
