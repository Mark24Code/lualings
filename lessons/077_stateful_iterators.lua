-- Exercise 77: Stateful vs Stateless Iterators
-- Stateless iterators use the for-loop state and previous index.
-- Stateful iterators use closures to maintain their own state.

-- Stateless: ipairs is a good example
-- for i, v in ipairs(t) do
--   i is the index, v is the value
--   The iterator function receives (t, previous_index) and returns (next_index, value)
-- end

-- A custom stateless iterator
local function each_with_index(t, prev_index)
    local next_index = (prev_index or 0) + 1
    if next_index <= #t then
        return next_index, t[next_index]
    end
end

local items = {}
for i, v in each_with_index, {10, 20, 30} do
    items[#items + 1] = i .. ":" .. v
end
assert(#items == TODO)
assert(items[1] == TODO)

-- Stateful: uses closure to maintain state
local function fibonacci_gen()
    local a, b = 0, 1
    return function()
        local result = a
        a, b = b, a + b
        return result
    end
end

local fibs = {}
for v in fibonacci_gen() do
    fibs[#fibs + 1] = v
    if #fibs >= 6 then break end
end
assert(fibs[1] == TODO)
assert(fibs[6] == TODO)
