-- Exercise 31: Closures and Upvalues
-- 练习 31：闭包与上值
-- A closure is a function that captures local variables from its
-- 闭包是一个函数，它捕获来自其
-- enclosing scope. These captured variables are called upvalues.
-- 外围作用域的局部变量。这些被捕获的变量称为上值。

local function make_counter(start)
    local count = start
    return function()
        count = count + 1
        return count
    end
end

local c = make_counter(0)
assert(c() == TODO)
assert(c() == TODO)
assert(c() == TODO)

-- Each closure gets its own copy of the upvalue
-- 每个闭包都拥有自己的上值副本
local c1 = make_counter(0)
local c2 = make_counter(100)
assert(c1() == TODO)
assert(c1() == TODO)
assert(c2() == TODO)
assert(c2() == TODO)

-- Demonstrating shared vs independent closures
-- 演示共享闭包与独立闭包的区别
local function make_shared()
    local value = 0
    return function() value = value + 1; return value end,
           function() value = value + 10; return value end
end

local inc1, inc10 = make_shared()
assert(inc1() == TODO)
assert(inc1() == TODO)
assert(inc10() == TODO)
