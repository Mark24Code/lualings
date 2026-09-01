-- Exercise 41: string.gmatch Iterator
-- gmatch returns an iterator that yields all matches of a pattern.

-- Extract all words from a string
local words = {}
for word in string.gmatch("hello beautiful world", "%a+") do
    words[#words + 1] = word
end
assert(words[1] == TODO)
assert(words[2] == TODO)
assert(words[3] == TODO)
assert(#words == TODO)

-- Extract all numbers from a string
local numbers = {}
for num in string.gmatch("item1 price:42 qty:7", "%d+") do
    numbers[#numbers + 1] = tonumber(num)
end
assert(#numbers == TODO)
assert(numbers[1] == TODO)
assert(numbers[2] == TODO)

-- Extract key-value pairs
local data = {}
for k, v in string.gmatch("a=1;b=2;c=3", "([%w]+)=([%w]+)") do
    data[k] = tonumber(v)
end
assert(data.a == TODO)
assert(data.b == TODO)
assert(data.c == TODO)
