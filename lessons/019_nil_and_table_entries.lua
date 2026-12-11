-- Exercise 19: Nil and Table Entries
-- 练习 19：nil 与表条目
-- Accessing a missing key returns nil.
-- 访问缺失的键会返回 nil。
-- Setting a key to nil removes it from the table.
-- 将键设为 nil 会把它从表中移除。

local t = {a = 1, b = 2, c = 3}

-- Accessing missing keys
-- 访问缺失的键
assert(t.a == 1)
assert(t.d == nil)

-- Removing an entry by setting to nil
-- 通过设为 nil 来移除条目
t.b = nil
assert(t.b == nil)

-- pairs() skips nil values
-- pairs() 会跳过 nil 值
local count = 0
for k, v in pairs(t) do
    count = count + 1
end
assert(count == 2)

-- Adding new entries dynamically
-- 动态添加新条目
t.new_key = "new value"
assert(t.new_key == "new value")
assert(t["new_key"] == "new value")

-- The 'in' operator checks for nil
-- “in” 运算符用于检查是否为 nil
assert((t.a ~= nil) == true)
assert((t.d ~= nil) == false)
