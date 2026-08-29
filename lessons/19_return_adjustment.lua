-- Exercise 19: Return Value Adjustment
-- Lua adjusts the number of values in specific contexts.

local function multi()
    return 1, 2, 3
end

-- When NOT the last expression, only the first value is used
local a = multi()
assert(a == TODO)

-- When the LAST expression, all values are kept
local p, q = 10, multi()
assert(p == TODO)
assert(q == TODO)

-- In a return statement, all values are returned
local function wrapper()
    return multi()
end
local r, s, t = wrapper()
assert(r == TODO)
assert(s == TODO)
assert(t == TODO)

-- But if there's a comma after, only first value is used
local function wrapper2()
    return multi(), nil
end
local u, v, w = wrapper2()
assert(u == TODO)
assert(v == TODO)
assert(w == TODO)
