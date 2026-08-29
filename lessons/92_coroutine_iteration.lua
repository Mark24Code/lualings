-- Exercise 92: Lua 5.5 — Coroutine Iteration Pattern
-- Coroutines can implement generators for the generic for loop.

-- A coroutine-based range generator
local function range_gen(a, b)
    return coroutine.wrap(function()
        for i = a, b do
            coroutine.yield(i)
        end
    end)
end

local sum = 0
for v in range_gen(1, 10) do
    sum = sum + v
end
assert(sum == TODO)

-- A coroutine-based state machine iterator
local function state_machine(states)
    local current = 1
    return coroutine.wrap(function()
        while current <= #states do
            coroutine.yield(states[current])
            current = current + 1
        end
    end)
end

local results = {}
for state in state_machine({"init", "running", "done"}) do
    results[#results + 1] = state
end
assert(results[1] == TODO)
assert(results[3] == TODO)

-- Infinite generator using coroutine.wrap
local function counter(start, step)
    local n = start - step
    return function()
        n = n + step
        return n
    end
end

local vals = {}
for v in counter(0, 2) do
    vals[#vals + 1] = v
    if #vals >= 5 then break end
end
assert(vals[1] == TODO)
assert(vals[5] == TODO)
