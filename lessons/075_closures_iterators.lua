-- Exercise 75: Closures as Iterators
-- 练习 75：将闭包用作迭代器
-- You can create iterator functions using closures.
-- 你可以使用闭包创建迭代器函数。

-- A range iterator
-- 一个范围迭代器
local function range(start, stop, step)
    step = step or 1
    local current = start - step
    return function()
        current = current + step
        if current <= stop then
            return current
        end
    end
end

local sum = 0
for v in range(1, 5) do
    sum = sum + v
end
assert(sum == TODO)

local result = {}
for v in range(10, 20, 3) do
    result[#result + 1] = v
end
assert(#result == TODO)
assert(result[1] == TODO)
assert(result[2] == TODO)

-- A stateful iterator that remembers its position
-- 一个记住自身位置的有状态迭代器
local function sliding_window(t, size)
    local pos = 0
    return function()
        pos = pos + 1
        if pos + size - 1 <= #t then
            local window = {}
            for i = pos, pos + size - 1 do
                window[#window + 1] = t[i]
            end
            return window
        end
    end
end

local windows = {}
for w in sliding_window({1, 2, 3, 4, 5}, 3) do
    windows[#windows + 1] = w
end
assert(#windows == TODO)
assert(windows[1][1] == TODO)
assert(windows[1][3] == TODO)
