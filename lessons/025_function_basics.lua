-- Exercise 25: Function Definitions and Calls
-- 练习 25：函数定义与调用
-- Functions are first-class values in Lua.
-- 在 Lua 中函数是一等值。
-- You can store them in variables, tables, and pass them as arguments.
-- 你可以把它们存入变量、表，并作为参数传递。

-- Standard function definition
-- 标准函数定义
local function add(a, b)
    return a + b
end

assert(add(2, 3) == TODO)

-- Functions as values (anonymous functions)
-- 函数作为值（匿名函数）
local multiply = function(a, b)
    return a * b
end

assert(multiply(4, 5) == TODO)

-- Functions in tables
-- 表中的函数
local ops = {
    add = function(a, b) return a + b end,
    sub = function(a, b) return a - b end,
}

assert(ops.add(10, 3) == TODO)
assert(ops.sub(10, 3) == TODO)

-- Functions can return functions
-- 函数可以返回函数
local function make_adder(n)
    return function(x)
        return x + n
    end
end

local add5 = make_adder(5)
assert(add5(10) == TODO)
assert(add5(20) == TODO)
