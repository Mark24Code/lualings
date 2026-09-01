-- Exercise 40: Generic for Loop
-- The generic for loop uses an iterator function.
-- for var in iterator do ... end

-- ipairs iterates over array sequences
local sum = 0
for i, v in ipairs({10, 20, 30}) do
    sum = sum + v
end
assert(sum == TODO)

-- pairs iterates over all table entries
local keys = {}
for k, v in pairs({a = 1, b = 2, c = 3}) do
    keys[#keys + 1] = k
end
assert(#keys == TODO)

-- string.gmatch iterates over pattern matches
local words = {}
for word in string.gmatch("hello world foo bar", "%S+") do
    words[#words + 1] = word
end
assert(words[1] == TODO)
assert(#words == TODO)

-- You can break out of a generic for loop
local first_negative
for _, v in ipairs({3, 7, -2, 9}) do
    if v < 0 then
        first_negative = v
        break
    end
end
assert(first_negative == TODO)
