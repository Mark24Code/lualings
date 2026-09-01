-- Exercise 31: Closures and Upvalues
-- A closure is a function that captures local variables from its
-- enclosing scope. These captured variables are called upvalues.

local function make_counter(start)
    local count = start
    return function()
        count = count + 1
        return count
    end
end

local c = make_counter(0)
assert(c() == TODO)
assert(c() == TODO)
assert(c() == TODO)

-- Each closure gets its own copy of the upvalue
local c1 = make_counter(0)
local c2 = make_counter(100)
assert(c1() == TODO)
assert(c1() == TODO)
assert(c2() == TODO)
assert(c2() == TODO)

-- Demonstrating shared vs independent closures
local function make_shared()
    local value = 0
    return function() value = value + 1; return value end,
           function() value = value + 10; return value end
end

local inc1, inc10 = make_shared()
assert(inc1() == TODO)
assert(inc1() == TODO)
assert(inc10() == TODO)
