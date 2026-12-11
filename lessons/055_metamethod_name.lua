-- Exercise 55: Lua 5.5 — __name Metatable Field
-- 练习 55：Lua 5.5 —— __name 元表字段
-- The __name field in a metatable provides a name for tostring()
-- 元表中的 __name 字段为 tostring() 提供一个名称，
-- and error messages. It is NOT a metamethod — it is a plain field.
-- 也用于错误消息。它不是元方法，而是一个普通字段。

local Point = {}
Point.__index = Point
Point.__name = "Point"

function Point.new(x, y)
    return setmetatable({ x = x, y = y }, Point)
end

function Point.__tostring(self)
    return string.format("Point(%d, %d)", self.x, self.y)
end

local p = Point.new(1, 2)
assert(tostring(p) == TODO)

-- __name does not change what type() returns — tables are still "table"
-- __name 不会改变 type() 的返回值，表仍然是 "table"
assert(type(p) == TODO)  -- still "table" / 仍然是 "table"

-- __name affects error messages by providing a readable name
-- __name 通过提供一个可读的名称来影响错误消息
-- When you call a non-function on a Point, the error includes "Point"
-- 当你对 Point 调用一个非函数值时，错误消息中会包含 "Point"
-- (without __name, it would just say "table")
-- （没有 __name 时，它只会显示 "table"）
local mt = getmetatable(p)
assert(mt.__name == TODO)
