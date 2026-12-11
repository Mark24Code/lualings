-- Exercise 13: Table Construction
-- 练习 13：表构造
-- Tables are Lua's only data structure.
-- 表是 Lua 唯一的数据结构。
-- They can be created using curly braces.
-- 可以使用花括号创建表。

-- Empty table
-- 空表
local empty = {}
assert(type(empty) == TODO)

-- Array-style (integer-indexed)
-- 数组风格（整数索引）
local arr = {10, 20, 30}
assert(arr[1] == TODO)
assert(arr[2] == TODO)
assert(arr[3] == TODO)

-- Dictionary-style (string-keyed)
-- 字典风格（字符串键）
local dict = {name = "Lua", version = 5.5}
assert(dict.name == TODO)
assert(dict["version"] == TODO)

-- Mixed table
-- 混合表
local mixed = {1, 2, name = "test", [true] = "yes"}
assert(mixed[1] == TODO)
assert(mixed.name == TODO)
assert(mixed[true] == TODO)

-- Computed keys
-- 计算键
local key = "score"
local t = {[key] = 100}
assert(t.score == TODO)

-- Long table constructor (trailing comma is allowed)
-- 长表构造器（允许尾随逗号）
local colors = {
    "red",
    "green",
    "blue",
}
assert(#colors == TODO)
