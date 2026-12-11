-- Exercise 21: while and repeat/until
-- 练习 21：while 与 repeat/until
-- while loops while a condition is true.
-- while 在条件为真时循环。
-- repeat/until loops until a condition becomes true (executes at least once).
-- repeat/until 循环直到条件变为真（至少执行一次）。

-- while loop
-- while 循环
local sum = 0
local i = 1
while i <= 5 do
    sum = sum + i
    i = i + 1
end
assert(sum == TODO)

-- repeat/until: the condition is checked AFTER the body
-- repeat/until：条件在循环体之后检查
local attempts = 0
local value
repeat
    attempts = attempts + 1
    value = attempts * attempts
until value > 20

assert(attempts == TODO)
assert(value == TODO)

-- repeat/until can access variables declared inside the loop
-- repeat/until 可以访问在循环内部声明的变量
local found = false
local nums = {3, 7, 2, 9, 5}
local j = 1
local result
repeat
    result = nums[j]
    j = j + 1
until result == 9 or j > #nums

assert(result == TODO)
