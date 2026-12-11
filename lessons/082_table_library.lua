-- Exercise 82: Standard Library — table
-- 练习 82：标准库 — table
-- Lua's table library provides functions for manipulating tables.
-- Lua 的 table 库提供操作表的函数。

-- table.insert adds elements to an array
-- table.insert 向数组添加元素
local t = {1, 2, 3}
table.insert(t, 4)
assert(#t == TODO)
assert(t[4] == TODO)

-- table.insert at a position
-- 在指定位置调用 table.insert
table.insert(t, 2, 99)
assert(t[2] == TODO)
assert(t[4] == TODO)

-- table.remove removes and returns an element
-- table.remove 移除并返回一个元素
local removed = table.remove(t)
assert(removed == TODO)
assert(#t == TODO)

-- table.remove at a position
-- 在指定位置调用 table.remove
local removed2 = table.remove(t, 1)
assert(removed2 == TODO)

-- table.sort sorts in-place
-- table.sort 就地排序
local nums = {5, 3, 1, 4, 2}
table.sort(nums)
assert(nums[1] == TODO)
assert(nums[5] == TODO)

-- table.sort with custom comparator (descending)
-- 使用自定义比较函数的 table.sort（降序）
table.sort(nums, function(a, b) return a > b end)
assert(nums[1] == TODO)

-- table.concat concatenates array elements
-- table.concat 拼接数组元素
local parts = {"a", "b", "c"}
assert(table.concat(parts) == TODO)
assert(table.concat(parts, "-") == TODO)

-- table.pack / table.unpack
-- table.pack 与 table.unpack
local packed = table.pack(1, 2, 3)
assert(packed.n == TODO)
assert(packed[1] == TODO)

local a, b, c = table.unpack(packed)
assert(a == TODO)
assert(c == TODO)
