-- Exercise 54: Coroutine Control Flow
-- Coroutines can be used to implement generators, producers, and consumers.

-- A generator that produces Fibonacci numbers
local function fibonacci()
    local a, b = 0, 1
    return coroutine.create(function()
        while true do
            coroutine.yield(a)
            a, b = b, a + b
        end
    end)
end

local fib = fibonacci()
local results = {}
for _ = 1, 8 do
    local _, val = coroutine.resume(fib)
    results[#results + 1] = val
end
assert(results[1] == TODO)
assert(results[2] == TODO)
assert(results[3] == TODO)
assert(results[8] == TODO)

-- A producer-consumer pattern
local function producer()
    local co = coroutine.create(function()
        for i = 1, 5 do
            coroutine.yield("item_" .. i)
        end
    end)
    return co
end

local function consumer(prod)
    local items = {}
    while coroutine.status(prod) ~= "dead" do
        local ok, item = coroutine.resume(prod)
        if ok and item then
            items[#items + 1] = item
        end
    end
    return items
end

local items = consumer(producer())
assert(#items == TODO)
assert(items[1] == TODO)
assert(items[5] == TODO)
