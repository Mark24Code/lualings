-- Exercise 95: Debug Library — Upvalues
-- 练习 95：调试库 —— 上值
-- debug.getupvalue and debug.setupvalue let you inspect and modify
-- debug.getupvalue 和 debug.setupvalue 让你可以检查和修改
-- upvalues of closures.
-- 闭包的上值。

local function make_adder(n)
    return function(x)
        return x + n
    end
end

local add5 = make_adder(5)

-- Get the upvalue
-- 获取上值
local name1, val1 = debug.getupvalue(add5, 1)
assert(name1 == TODO)
assert(val1 == TODO)

-- Modify the upvalue
-- 修改上值
debug.setupvalue(add5, 1, 100)
assert(add5(1) == TODO)  -- 1 + 100 = 101 / 结果：1 + 100 = 101

-- Multiple upvalues
-- 多个上值
local function make_multiplier(a, b)
    return function(x)
        return x * a + b
    end
end

local mul = make_multiplier(2, 3)

local n1, v1 = debug.getupvalue(mul, 1)
local n2, v2 = debug.getupvalue(mul, 2)
assert(n1 == TODO)
assert(v1 == TODO)
assert(n2 == TODO)
assert(v2 == TODO)

assert(mul(10) == TODO)  -- 10 * 2 + 3 = 23 / 结果：10 * 2 + 3 = 23
