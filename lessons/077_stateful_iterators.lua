-- Exercise 77: Stateful vs Stateless Iterators
-- 练习 77：有状态迭代器与无状态迭代器
-- Stateless iterators use the for-loop state and previous index.
-- 无状态迭代器使用 for 循环提供的状态和上一个索引。
-- Stateful iterators use closures to maintain their own state.
-- 有状态迭代器使用闭包维护自身的状态。

-- Stateless: ipairs is a good example
-- 无状态：ipairs 就是一个很好的例子
-- for i, v in ipairs(t) do
-- 遍历 ipairs(t) 的 for 循环结构如下：
--   i is the index, v is the value
--   i 是索引，v 是值
--   The iterator function receives (t, previous_index) and returns (next_index, value)
--   迭代器函数接收 (t, previous_index)，返回 (next_index, value)
-- end
-- （循环结束）

-- A custom stateless iterator
-- 一个自定义的无状态迭代器
local function each_with_index(t, prev_index)
    local next_index = (prev_index or 0) + 1
    if next_index <= #t then
        return next_index, t[next_index]
    end
end

local items = {}
for i, v in each_with_index, {10, 20, 30} do
    items[#items + 1] = i .. ":" .. v
end
assert(#items == TODO)
assert(items[1] == TODO)

-- Stateful: uses closure to maintain state
-- 有状态：使用闭包来维护状态
local function fibonacci_gen()
    local a, b = 0, 1
    return function()
        local result = a
        a, b = b, a + b
        return result
    end
end

local fibs = {}
for v in fibonacci_gen() do
    fibs[#fibs + 1] = v
    if #fibs >= 6 then break end
end
assert(fibs[1] == TODO)
assert(fibs[6] == TODO)
