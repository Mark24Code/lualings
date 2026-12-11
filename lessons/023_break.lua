-- Exercise 23: break
-- 练习 23：break
-- break exits the innermost enclosing loop (while, repeat, or for).
-- break 退出最内层的循环（while、repeat 或 for）。

-- break from while
-- 从 while 中 break
local n = 0
while true do
    n = n + 1
    if n >= 10 then
        break
    end
end
assert(n == TODO)

-- break from for
-- 从 for 中 break
local last = 0
for i = 1, 100 do
    if i > 50 then
        last = i
        break
    end
end
assert(last == TODO)

-- break only exits the innermost loop
-- break 只退出最内层循环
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
