-- Exercise 80: Debug Library — Upvalues
-- debug.getupvalue and debug.setupvalue let you inspect and modify
-- upvalues of closures.

local function make_adder(n)
    return function(x)
        return x + n
    end
end

local add5 = make_adder(5)

-- Get the upvalue
local name1, val1 = debug.getupvalue(add5, 1)
assert(name1 == TODO)
assert(val1 == TODO)

-- Modify the upvalue
debug.setupvalue(add5, 1, 100)
assert(add5(1) == TODO)  -- 1 + 100 = 101

-- Multiple upvalues
local function make_multiplier(a, b)
    return function(x)
        return x * a + b
    end
end

local mul = make_multiplier(2, 3)

local n1, v1 = debug.getupvalue(mul, 1)
local n2, v2 = debug.getupvalue(mul, 2)
assert(n1 == TODO)
assert(v1 == TODO)
assert(n2 == TODO)
assert(v2 == TODO)

assert(mul(10) == TODO)  -- 10 * 2 + 3 = 23
