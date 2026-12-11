-- Exercise 52: Arithmetic Metamethods
-- 练习 52：算术元方法
-- Lua calls metamethods when arithmetic operators are applied to values
-- 当算术运算符作用于那些原生不支持这些运算的值时，
-- that don't natively support those operations.
-- Lua 会调用元方法。

local Vector = {}
Vector.__index = Vector

function Vector.new(x, y)
    return setmetatable({ x = x, y = y }, Vector)
end

Vector.__add = function(a, b)
    return Vector.new(a.x + b.x, a.y + b.y)
end

Vector.__sub = function(a, b)
    return Vector.new(a.x - b.x, a.y - b.y)
end

Vector.__mul = function(a, scalar)
    return Vector.new(a.x * scalar, a.y * scalar)
end

Vector.__unm = function(self)
    return Vector.new(-self.x, -self.y)
end

local v1 = Vector.new(1, 2)
local v2 = Vector.new(3, 4)

local v3 = v1 + v2
assert(v3.x == TODO)
assert(v3.y == TODO)

local v4 = v2 - v1
assert(v4.x == TODO)
assert(v4.y == TODO)

local v5 = v1 * 3
assert(v5.x == TODO)
assert(v5.y == TODO)

local v6 = -v1
assert(v6.x == TODO)
assert(v6.y == TODO)
