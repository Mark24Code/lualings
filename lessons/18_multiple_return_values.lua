-- Exercise 18: Multiple Return Values
-- A function can return multiple values.
-- How many are kept depends on context.

local function get_position()
    return 10, 20, 30
end

-- In a direct assignment: all values are kept
local x, y, z = get_position()
assert(x == TODO)
assert(y == TODO)
assert(z == TODO)

-- Fewer variables: only the first N values are kept
local a, b = get_position()
assert(a == TODO)
assert(b == TODO)

-- As arguments to another function: all values are passed
-- (unless it's the last expression in the list)
local function use_two(m, n)
    return m + n
end
assert(use_two(get_position()) == TODO)

-- In a table constructor: all values are kept
local t = {get_position()}
assert(t[1] == TODO)
assert(t[2] == TODO)
assert(t[3] == TODO)
