-- Exercise 47: Metatables and __index
-- 练习 47：元表与 __index
-- A metatable changes the behavior of a table when certain events occur.
-- 元表在特定事件发生时改变表的行为。
-- __index is called when you access a key that doesn't exist.
-- 当你访问一个不存在的键时会调用 __index。

local mt = {
    __index = function(t, key)
        return "missing:" .. key
    end
}

local t = {}
setmetatable(t, mt)

-- All key lookups on an empty table go through __index
-- 对空表的所有键查找都会经过 __index
assert(t.example == TODO)
assert(t.anything == TODO)

-- __index can also be a table (delegation pattern)
-- __index 也可以是一个表（委托模式）
local defaults = {color = "red", size = 10}
local obj = setmetatable({}, { __index = defaults })

assert(obj.color == TODO)
assert(obj.size == TODO)
assert(obj.missing == TODO)  -- falls through to __index / 会落到 __index

-- Changing the metatable dynamically
-- 动态更换元表
setmetatable(obj, { __index = { color = "blue", speed = 100 } })
assert(obj.color == TODO)
assert(obj.speed == TODO)
