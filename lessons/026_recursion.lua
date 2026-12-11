-- Exercise 26: Recursive Functions
-- 练习 26：递归函数
-- Functions in Lua can call themselves directly.
-- Lua 中的函数可以直接调用自身。

local function factorial(n)
    if n <= 1 then
        return 1
    end
    return n * factorial(n - 1)
end

assert(factorial(0) == TODO)
assert(factorial(1) == TODO)
assert(factorial(5) == TODO)
assert(factorial(10) == TODO)

-- Mutual recursion: two functions calling each other
-- 相互递归：两个函数互相调用
local function is_even(n)
    if n == 0 then return true end
    return is_odd(n - 1)
end

function is_odd(n)
    if n == 0 then return false end
    return is_even(n - 1)
end

assert(is_even(4) == TODO)
assert(is_odd(7) == TODO)
assert(is_even(0) == TODO)
