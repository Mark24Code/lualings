-- Exercise 76: Generic-for Protocol
-- 练习 76：泛型 for 协议
-- The generic-for protocol expects an iterator function, state, and initial index.
-- 泛型 for 协议需要一个迭代器函数、状态和初始索引。
-- The iterator returns index and value (or nil to stop).
-- 迭代器返回索引和值（或返回 nil 以停止）。

-- Basic generic-for: the iterator function is the function after 'in'
-- 基本的泛型 for：迭代器函数是 'in' 之后的那个函数
local function count_up(state, prev)
    local next_val = (prev or 0) + 1
    if next_val <= state then
        return next_val, next_val
    end
end

local sum = 0
for _, v in count_up, 3 do  -- state=3, initial index=nil / state=3，初始索引=nil
    sum = sum + v
end
assert(sum == TODO)

-- A custom iterator that filters
-- 一个用于过滤的自定义迭代器
local function filter(t, pred)
    local i = 0
    return function()
        repeat
            i = i + 1
        until i > #t or pred(t[i])
        if i <= #t then
            return i, t[i]
        end
    end
end

-- ipairs is the built-in stateless iterator for sequences
-- ipairs 是用于序列的内置无状态迭代器
local values = {}
for i, v in ipairs({10, 20, 30, 40, 50}) do
    if i <= 3 then
        values[#values + 1] = v
    else
        break
    end
end
assert(#values == TODO)
assert(values[1] == TODO)
