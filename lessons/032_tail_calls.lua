-- Exercise 32: Tail Calls
-- 练习 32：尾调用
-- Lua guarantees tail-call optimization.
-- Lua 保证尾调用优化。
-- A tail call doesn't consume extra stack space.
-- 尾调用不会消耗额外的栈空间。

-- A function call in tail position is a tail call:
-- 处于尾位置的函数调用就是尾调用：
-- "return f(args)" where f is the LAST thing before return
-- 即 "return f(args)"，其中 f 是 return 之前的最后一个内容

local function tail_factorial(n, acc)
    acc = acc or 1
    if n <= 1 then
        return acc
    end
    return tail_factorial(n - 1, acc * n)  -- tail call! / 尾调用！
end

assert(tail_factorial(5) == TODO)
assert(tail_factorial(10) == TODO)

-- Non-tail call: the result is used in an expression
-- 非尾调用：结果被用于某个表达式中
local function non_tail(n, acc)
    acc = acc or 1
    if n <= 1 then
        return acc
    end
    return non_tail(n - 1, acc * n) * 1  -- NOT a tail call! / 不是尾调用！
end

-- Both produce the same result, but tail calls don't grow the stack
-- 两者结果相同，但尾调用不会使栈增长
assert(non_tail(5) == TODO)

-- Practical use: trampolining
-- 实际应用：蹦床（trampolining）
-- With tail calls, you can write recursive algorithms without
-- 借助尾调用，你可以编写递归算法，而无需
-- worrying about stack overflow
-- 担心栈溢出
local function is_even(n)
    if n == 0 then return true end
    return is_odd(n - 1)  -- tail call / 尾调用
end

function is_odd(n)
    if n == 0 then return false end
    return is_even(n - 1)  -- tail call / 尾调用
end

assert(is_even(100000) == TODO)  -- works! No stack overflow / 可行！没有栈溢出
