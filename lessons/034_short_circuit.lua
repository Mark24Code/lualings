-- Exercise 34: Short-Circuit Evaluation
-- Lua's 'and' and 'or' operators short-circuit:
-- they return one of their operands without evaluating the other.

-- 'and' returns the first false value, or the last value if all true
assert(("hello" and 42) == TODO)
assert((false and "never") == TODO)
assert((nil and "never") == TODO)
assert(("a" and "b" and "c") == TODO)

-- 'or' returns the first true value, or the last value if all false
assert((true or "never") == TODO)
assert(("value" or "default") == TODO)
assert((nil or "default") == TODO)
assert((false or nil or "fallback") == TODO)

-- Idiomatic Lua patterns using 'or' for defaults
local function greet(name)
    return "Hello, " .. (name or "World") .. "!"
end
assert(greet("Alice") == TODO)
assert(greet(nil) == TODO)

-- Idiomatic Lua pattern using 'and' for conditionals
local function safe_divide(a, b)
    return b ~= 0 and (a / b) or nil
end
assert(safe_divide(10, 2) == TODO)
assert(safe_divide(10, 0) == TODO)
