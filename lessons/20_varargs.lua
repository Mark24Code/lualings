-- Exercise 20: Varargs and select
-- Lua functions can accept variable numbers of arguments using '...'

local function varargs(...)
    local args = {...}
    return #args
end

assert(varargs() == TODO)
assert(varargs(1) == TODO)
assert(varargs(1, 2, 3) == TODO)

-- select('#', ...) returns the number of arguments
local function count(...)
    return select('#', ...)
end

assert(count(1, 2, 3) == TODO)
assert(count() == TODO)

-- select(n, ...) returns arguments starting from position n
local function first_two(...)
    return select(1, ...)
end
local function second(...)
    return select(2, ...)
end

assert(first_two(10, 20, 30) == TODO)
assert(second(10, 20, 30) == TODO)

-- The '...' collects all arguments into a table (using table.pack or {...})
local function pack(...)
    return select('#', ...), ...
end

local n, v1, v2 = pack("a", "b")
assert(n == TODO)
assert(v1 == TODO)
assert(v2 == TODO)
