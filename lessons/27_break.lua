-- Exercise 27: break
-- break exits the innermost enclosing loop (while, repeat, or for).

-- break from while
local n = 0
while true do
    n = n + 1
    if n >= 10 then
        break
    end
end
assert(n == TODO)

-- break from for
local last = 0
for i = 1, 100 do
    if i > 50 then
        last = i
        break
    end
end
assert(last == TODO)

-- break only exits the innermost loop
local results = {}
for i = 1, 3 do
    for j = 1, 3 do
        if j == 2 then break end
        results[#results + 1] = i * 10 + j
    end
end
assert(#results == TODO)
assert(results[1] == TODO)
assert(results[2] == TODO)
