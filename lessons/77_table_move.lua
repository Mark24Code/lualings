-- Exercise 77: Table.move
-- table.move copies elements from one table to another.

local src = {1, 2, 3, 4, 5}
local dst = {}

-- Copy elements 2-4 from src to dst starting at position 1
table.move(src, 2, 4, 1, dst)
assert(dst[1] == TODO)
assert(dst[2] == TODO)
assert(dst[3] == TODO)
assert(#dst == TODO)

-- Move within the same table
local t = {10, 20, 30, 40, 50}
table.move(t, 1, 3, 4)  -- copy first 3 elements to positions 4-6
assert(t[4] == TODO)
assert(t[5] == TODO)
assert(t[6] == TODO)

-- Move to an overlapping position
local arr = {1, 2, 3, 4, 5}
table.move(arr, 1, 3, 2)  -- shift elements right
assert(arr[1] == TODO)
assert(arr[2] == TODO)
assert(arr[3] == TODO)
