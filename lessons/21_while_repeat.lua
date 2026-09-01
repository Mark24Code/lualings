-- Exercise 21: while and repeat/until
-- while loops while a condition is true.
-- repeat/until loops until a condition becomes true (executes at least once).

-- while loop
local sum = 0
local i = 1
while i <= 5 do
    sum = sum + i
    i = i + 1
end
assert(sum == TODO)

-- repeat/until: the condition is checked AFTER the body
local attempts = 0
local value
repeat
    attempts = attempts + 1
    value = attempts * attempts
until value > 20

assert(attempts == TODO)
assert(value == TODO)

-- repeat/until can access variables declared inside the loop
local found = false
local nums = {3, 7, 2, 9, 5}
local j = 1
local result
repeat
    result = nums[j]
    j = j + 1
until result == 9 or j > #nums

assert(result == TODO)
