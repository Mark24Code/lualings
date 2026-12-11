-- Exercise 51: __tostring and __len
-- 练习 51：__tostring 与 __len
-- __tostring controls what tostring() and print() display.
-- __tostring 控制 tostring() 和 print() 显示的内容。
-- __len controls what # returns.
-- __len 控制 # 返回的内容。

local Vector = {}
Vector.__index = Vector

function Vector.new(x, y)
    return setmetatable({ x = x, y = y }, Vector)
end

Vector.__tostring = function(self)
    return string.format("Vector(%d, %d)", self.x, self.y)
end

Vector.__len = function(self)
    -- Return the magnitude (simplified: just x + y for this exercise)
    -- 返回模长（简化处理：本练习中就是 x + y）
    return self.x + self.y
end

local v = Vector.new(3, 4)

assert(tostring(v) == TODO)
assert(#v == TODO)

-- Without __tostring, tables print as table addresses
-- 没有 __tostring 时，表会打印为表的地址
local plain = {1, 2, 3}
local plain_str = tostring(plain)
assert(plain_str:match("^table:") == TODO)

-- With __tostring, we control the representation
-- 有了 __tostring，我们就可以控制表示形式
assert(tostring(v) ~= plain_str)
