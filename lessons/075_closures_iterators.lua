-- Exercise 75: Closures as Iterators
-- You can create iterator functions using closures.

-- A range iterator
local function range(start, stop, step)
    step = step or 1
    local current = start - step
    return function()
        current = current + step
        if current <= stop then
            return current
        end
    end
end

local sum = 0
for v in range(1, 5) do
    sum = sum + v
end
assert(sum == TODO)

local result = {}
for v in range(10, 20, 3) do
    result[#result + 1] = v
end
assert(#result == TODO)
assert(result[1] == TODO)
assert(result[2] == TODO)

-- A stateful iterator that remembers its position
local function sliding_window(t, size)
    local pos = 0
    return function()
        pos = pos + 1
        if pos + size - 1 <= #t then
            local window = {}
            for i = pos, pos + size - 1 do
                window[#window + 1] = t[i]
            end
            return window
        end
    end
end

local windows = {}
for w in sliding_window({1, 2, 3, 4, 5}, 3) do
    windows[#windows + 1] = w
end
assert(#windows == TODO)
assert(windows[1][1] == TODO)
assert(windows[1][3] == TODO)
