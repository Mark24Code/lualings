-- Exercise 78: Custom Iterators
-- 练习 78：自定义迭代器
-- You can build any iterator pattern using the generic-for protocol.
-- 使用泛型 for 协议可以构建任意迭代器模式。

-- An iterator that yields permutations
-- 一个生成排列的迭代器
local function permutations(t)
    local n = #t
    local indices = {}
    for i = 1, n do indices[i] = i end

    local first = true
    return function()
        if first then
            first = false
            local result = {}
            for i = 1, n do result[i] = t[indices[i]] end
            return result
        end
        -- Simple permutation generation (next_permutation logic)
        -- 简单的排列生成（next_permutation 逻辑）
        local i = n - 1
        while i > 0 and indices[i] > indices[i + 1] do
            i = i - 1
        end
        if i == 0 then return nil end
        local j = n
        while indices[j] < indices[i] do j = j - 1 end
        indices[i], indices[j] = indices[j], indices[i]
        local left, right = i + 1, n
        while left < right do
            indices[left], indices[right] = indices[right], indices[left]
            left = left + 1
            right = right - 1
        end
        local result = {}
        for k = 1, n do result[k] = t[indices[k]] end
        return result
    end
end

local count = 0
for perm in permutations({1, 2, 3}) do
    count = count + 1
end
assert(count == TODO)  -- 3! = 6 / 3! 等于 6

-- An iterator that cycles through values
-- 一个循环遍历值的迭代器
local function cycle(t)
    local i = 0
    return function()
        i = i + 1
        if i > #t then i = 1 end
        return t[i]
    end
end

local results = {}
for v in cycle({"a", "b", "c"}) do
    results[#results + 1] = v
    if #results >= 7 then break end
end
assert(#results == TODO)
assert(results[1] == TODO)
assert(results[4] == TODO)  -- cycled back / 循环回到开头
