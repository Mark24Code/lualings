-- Exercise 17: Function Definitions and Calls
-- Functions are first-class values in Lua.
-- You can store them in variables, tables, and pass them as arguments.

-- Standard function definition
local function add(a, b)
    return a + b
end

assert(add(2, 3) == TODO)

-- Functions as values (anonymous functions)
local multiply = function(a, b)
    return a * b
end

assert(multiply(4, 5) == TODO)

-- Functions in tables
local ops = {
    add = function(a, b) return a + b end,
    sub = function(a, b) return a - b end,
}

assert(ops.add(10, 3) == TODO)
assert(ops.sub(10, 3) == TODO)

-- Functions can return functions
local function make_adder(n)
    return function(x)
        return x + n
    end
end

local add5 = make_adder(5)
assert(add5(10) == TODO)
assert(add5(20) == TODO)
