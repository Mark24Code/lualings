-- Exercise 22: Numeric for Loop
-- 练习 22：数值 for 循环
-- The numeric for loop iterates over a range with a step value.
-- 数值 for 循环按步长遍历一个范围。
-- for var = start, stop[, step] do ... end
-- 语法：for 变量 = 起始值, 终止值[, 步长] do ... end

-- Counting up
-- 向上计数
local sum = 0
for i = 1, 5 do
    sum = sum + i
end
assert(sum == TODO)

-- Counting with a step
-- 带步长计数
local evens = 0
for i = 2, 10, 2 do
    evens = evens + 1
end
assert(evens == TODO)

-- Counting down (step is negative)
-- 向下计数（步长为负）
local countdown = {}
for i = 5, 1, -1 do
    countdown[#countdown + 1] = i
end
assert(countdown[1] == TODO)
assert(countdown[5] == TODO)

-- The loop variable is local to the loop body
-- 循环变量在循环体内是局部的
local k = 100
for k = 1, 3 do end
assert(k == TODO)  -- still 100! / 仍然是 100！

-- Float step
-- 浮点步长
local values = {}
for i = 0, 1, 0.5 do
    values[#values + 1] = i
end
assert(#values == TODO)
assert(values[3] == TODO)
