-- Exercise 40: Generic for Loop
-- 练习 40：泛型 for 循环
-- The generic for loop uses an iterator function.
-- 泛型 for 循环使用迭代器函数。
-- for var in iterator do ... end
-- 语法：for 变量 in 迭代器 do ... end

-- ipairs iterates over array sequences
-- ipairs 遍历数组序列
local sum = 0
for i, v in ipairs({10, 20, 30}) do
    sum = sum + v
end
assert(sum == TODO)

-- pairs iterates over all table entries
-- pairs 遍历所有表条目
local keys = {}
for k, v in pairs({a = 1, b = 2, c = 3}) do
    keys[#keys + 1] = k
end
assert(#keys == TODO)

-- string.gmatch iterates over pattern matches
-- string.gmatch 遍历模式匹配项
local words = {}
for word in string.gmatch("hello world foo bar", "%S+") do
    words[#words + 1] = word
end
assert(words[1] == TODO)
assert(#words == TODO)

-- You can break out of a generic for loop
-- 你可以用 break 跳出泛型 for 循环
local first_negative
for _, v in ipairs({3, 7, -2, 9}) do
    if v < 0 then
        first_negative = v
        break
    end
end
assert(first_negative == TODO)
