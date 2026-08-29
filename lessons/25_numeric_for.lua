-- Exercise 25: Numeric for Loop
-- The numeric for loop iterates over a range with a step value.
-- for var = start, stop[, step] do ... end

-- Counting up
local sum = 0
for i = 1, 5 do
    sum = sum + i
end
assert(sum == TODO)

-- Counting with a step
local evens = 0
for i = 2, 10, 2 do
    evens = evens + 1
end
assert(evens == TODO)

-- Counting down (step is negative)
local countdown = {}
for i = 5, 1, -1 do
    countdown[#countdown + 1] = i
end
assert(countdown[1] == TODO)
assert(countdown[5] == TODO)

-- The loop variable is local to the loop body
local k = 100
for k = 1, 3 do end
assert(k == TODO)  -- still 100!

-- Float step
local values = {}
for i = 0, 1, 0.5 do
    values[#values + 1] = i
end
assert(#values == TODO)
assert(values[3] == TODO)
