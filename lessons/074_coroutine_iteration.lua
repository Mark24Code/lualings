-- Exercise 74: Lua 5.5 — Coroutine Iteration Pattern
-- 练习 74：Lua 5.5——协程迭代模式
-- Coroutines can implement generators for the generic for loop.
-- 协程可以为泛型 for 循环实现生成器。

-- A coroutine-based range generator
-- 一个基于协程的范围生成器
local function range_gen(a, b)
    return coroutine.wrap(function()
        for i = a, b do
            coroutine.yield(i)
        end
    end)
end

local sum = 0
for v in range_gen(1, 10) do
    sum = sum + v
end
assert(sum == TODO)

-- A coroutine-based state machine iterator
-- 一个基于协程的状态机迭代器
local function state_machine(states)
    local current = 1
    return coroutine.wrap(function()
        while current <= #states do
            coroutine.yield(states[current])
            current = current + 1
        end
    end)
end

local results = {}
for state in state_machine({"init", "running", "done"}) do
    results[#results + 1] = state
end
assert(results[1] == TODO)
assert(results[3] == TODO)

-- Infinite generator using coroutine.wrap
-- 使用 coroutine.wrap 的无限生成器
local function counter(start, step)
    local n = start - step
    return function()
        n = n + step
        return n
    end
end

local vals = {}
for v in counter(0, 2) do
    vals[#vals + 1] = v
    if #vals >= 5 then break end
end
assert(vals[1] == TODO)
assert(vals[5] == TODO)
