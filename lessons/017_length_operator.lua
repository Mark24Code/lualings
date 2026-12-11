-- Exercise 17: The Length Operator
-- 练习 17：长度运算符
-- The # operator returns the "length" of a table or string.
-- # 运算符返回表或字符串的“长度”。
-- For tables, it returns the length of the sequence part.
-- 对于表，它返回序列部分的长度。

-- Strings: straightforward byte count
-- 字符串：直接就是字节数
assert(#"hello" == TODO)
assert(#"" == TODO)

-- Tables: #t returns the boundary index
-- 表：#t 返回边界索引
local arr = {10, 20, 30, 40, 50}
assert(#arr == TODO)

-- A table with a hole (nil gap) has undefined behavior for #
-- 有空洞（nil 间隙）的表对 # 的行为是未定义的
local sparse = {1, 2, nil, 4, 5}
-- The length operator may return 2 or 5 — it's undefined!
-- 长度运算符可能返回 2 或 5——这是未定义的！
-- Avoid relying on # for sparse tables.
-- 避免对稀疏表依赖 #。

-- Non-sequence tables: # is unreliable
-- 非序列表：# 不可靠
local dict = {a = 1, b = 2, c = 3}
assert(#dict == TODO)  -- 0 (no integer sequence starting at 1) / 0（没有从 1 开始的整数序列）

-- A table with only string keys
-- 只有字符串键的表
local named = {foo = "bar"}
assert(#named == TODO)  -- 0 / 0（没有整数序列）
