-- Exercise 85: Lua 5.5 — Table Concatenation Patterns
-- Combining table operations for common patterns.

-- Flatten a nested table
local function flatten(t)
    local result = {}
    local function recurse(inner)
        for _, v in ipairs(inner) do
            if type(v) == "table" then
                recurse(v)
            else
                result[#result + 1] = v
            end
        end
    end
    recurse(t)
    return result
end

local nested = {1, {2, 3}, {4, {5, 6}}}
local flat = flatten(nested)
assert(#flat == TODO)
assert(flat[1] == TODO)
assert(flat[6] == TODO)

-- Create a lookup table from two arrays
local keys = {"a", "b", "c"}
local values = {1, 2, 3}
local lookup = {}
for i, k in ipairs(keys) do
    lookup[k] = values[i]
end
assert(lookup.a == TODO)
assert(lookup.c == TODO)

-- Filter with index
local function filter_with_index(t, pred)
    local result = {}
    for i, v in ipairs(t) do
        if pred(v, i) then
            result[#result + 1] = v
        end
    end
    return result
end

local evens = filter_with_index({1, 2, 3, 4, 5, 6}, function(v, i)
    return v % 2 == 0
end)
assert(#evens == TODO)
assert(evens[1] == TODO)
