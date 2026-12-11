-- Exercise 83: Table.move
-- 练习 83：table.move
-- table.move copies elements from one table to another.
-- table.move 将元素从一个表复制到另一个表。

local src = {1, 2, 3, 4, 5}
local dst = {}

-- Copy elements 2-4 from src to dst starting at position 1
-- 将 src 中第 2 到第 4 个元素复制到 dst，从位置 1 开始
table.move(src, 2, 4, 1, dst)
assert(dst[1] == TODO)
assert(dst[2] == TODO)
assert(dst[3] == TODO)
assert(#dst == TODO)

-- Move within the same table
-- 在同一个表内移动
local t = {10, 20, 30, 40, 50}
table.move(t, 1, 3, 4)  -- copy first 3 elements to positions 4-6 / 将前 3 个元素复制到位置 4-6
assert(t[4] == TODO)
assert(t[5] == TODO)
assert(t[6] == TODO)

-- Move to an overlapping position
-- 移动到重叠的位置
local arr = {1, 2, 3, 4, 5}
table.move(arr, 1, 3, 2)  -- shift elements right / 将元素向右移动
assert(arr[1] == TODO)
assert(arr[2] == TODO)
assert(arr[3] == TODO)
