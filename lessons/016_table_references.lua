-- Exercise 16: Table References and Mutation
-- 练习 16：表的引用与修改
-- Tables are objects: variables hold references, not copies.
-- 表是对象：变量持有的是引用，而不是副本。
-- Two variables can point to the same table.
-- 两个变量可以指向同一个表。

local original = {1, 2, 3}
local ref = original

-- Modifying through one reference affects the other.
-- 通过一个引用修改会影响另一个。
ref[1] = 99
assert(original[1] == TODO)

-- Assignment of tables copies the reference, not the data.
-- 表的赋值复制的是引用，而不是数据。
local a = {10}
local b = a
b[1] = 20
assert(a[1] == TODO)

-- But creating a new table is independent.
-- 但创建新表则是独立的。
local c = {10}
local d = {10}
assert(c == d == TODO)  -- different objects! / 不同的对象！
assert(c[1] == d[1])    -- but same contents / 但内容相同

-- Functions are also objects
-- 函数也是对象
local function foo() return 42 end
local bar = foo
assert(foo == bar)
bar = function() return 99 end
assert(foo() == TODO)
assert(bar() == TODO)
