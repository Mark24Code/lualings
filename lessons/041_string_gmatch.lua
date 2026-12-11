-- Exercise 41: string.gmatch Iterator
-- 练习 41：string.gmatch 迭代器
-- gmatch returns an iterator that yields all matches of a pattern.
-- gmatch 返回一个迭代器，逐一产出模式的所有匹配项。

-- Extract all words from a string
-- 从字符串中提取所有单词
local words = {}
for word in string.gmatch("hello beautiful world", "%a+") do
    words[#words + 1] = word
end
assert(words[1] == TODO)
assert(words[2] == TODO)
assert(words[3] == TODO)
assert(#words == TODO)

-- Extract all numbers from a string
-- 从字符串中提取所有数值
local numbers = {}
for num in string.gmatch("item1 price:42 qty:7", "%d+") do
    numbers[#numbers + 1] = tonumber(num)
end
assert(#numbers == TODO)
assert(numbers[1] == TODO)
assert(numbers[2] == TODO)

-- Extract key-value pairs
-- 提取键值对
local data = {}
for k, v in string.gmatch("a=1;b=2;c=3", "([%w]+)=([%w]+)") do
    data[k] = tonumber(v)
end
assert(data.a == TODO)
assert(data.b == TODO)
assert(data.c == TODO)
