-- Exercise 32: Tail Calls
-- Lua guarantees tail-call optimization.
-- A tail call doesn't consume extra stack space.

-- A function call in tail position is a tail call:
-- "return f(args)" where f is the LAST thing before return

local function tail_factorial(n, acc)
    acc = acc or 1
    if n <= 1 then
        return acc
    end
    return tail_factorial(n - 1, acc * n)  -- tail call!
end

assert(tail_factorial(5) == TODO)
assert(tail_factorial(10) == TODO)

-- Non-tail call: the result is used in an expression
local function non_tail(n, acc)
    acc = acc or 1
    if n <= 1 then
        return acc
    end
    return non_tail(n - 1, acc * n) * 1  -- NOT a tail call!
end

-- Both produce the same result, but tail calls don't grow the stack
assert(non_tail(5) == TODO)

-- Practical use: trampolining
-- With tail calls, you can write recursive algorithms without
-- worrying about stack overflow
local function is_even(n)
    if n == 0 then return true end
    return is_odd(n - 1)  -- tail call
end

function is_odd(n)
    if n == 0 then return false end
    return is_even(n - 1)  -- tail call
end

assert(is_even(100000) == TODO)  -- works! No stack overflow
