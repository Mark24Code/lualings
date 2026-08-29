-- Exercise 56: Generic-for Protocol
-- The generic-for protocol expects an iterator function, state, and initial index.
-- The iterator returns index and value (or nil to stop).

-- Basic generic-for: the iterator function is the function after 'in'
local function count_up(state, prev)
    local next_val = (prev or 0) + 1
    if next_val <= state then
        return next_val, next_val
    end
end

local sum = 0
for _, v in count_up, 3 do  -- state=3, initial index=nil
    sum = sum + v
end
assert(sum == TODO)

-- A custom iterator that filters
local function filter(t, pred)
    local i = 0
    return function()
        repeat
            i = i + 1
        until i > #t or pred(t[i])
        if i <= #t then
            return i, t[i]
        end
    end
end

-- ipairs is the built-in stateless iterator for sequences
local values = {}
for i, v in ipairs({10, 20, 30, 40, 50}) do
    if i <= 3 then
        values[#values + 1] = v
    else
        break
    end
end
assert(#values == TODO)
assert(values[1] == TODO)
