-- Exercise 50: __call Metamethod
-- 练习 50：__call 元方法
-- __call makes a table callable like a function.
-- __call 让表可以像函数一样被调用。

local counter = {
    value = 0,
    __call = function(self, increment)
        self.value = self.value + (increment or 1)
        return self.value
    end
}

setmetatable(counter, counter)  -- self-referential metatable / 自引用元表

assert(counter() == TODO)
assert(counter() == TODO)
assert(counter(5) == TODO)
assert(counter.value == TODO)

-- A more practical example: a "callable" object
-- 一个更实用的例子：“可调用”对象
local adder = {}
adder.__index = adder

function adder.new(n)
    return setmetatable({ n = n }, adder)
end

adder.__call = function(self, x)
    return self.n + x
end

local add10 = adder.new(10)
assert(add10(5) == TODO)
assert(add10(20) == TODO)
