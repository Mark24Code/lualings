-- Exercise 30: Expression Values
-- In Lua, almost everything is an expression that returns a value.
-- Many constructs that are statements in other languages return values.

-- and/or chains serve as conditional expressions (ternary-like)
local x = 10
local label = (x > 5) and "big" or "small"
assert(label == TODO)

-- The not operator returns a boolean
assert(not false == TODO)
assert(not true == TODO)

-- Multiple values in different contexts
local function multi() return 1, 2, 3 end

-- In a table: all values kept
local t = {multi(), "extra"}
assert(#t == TODO)

-- Function calls adjust to one value when not in last position
local function identity(x) return x end
assert(identity(multi()) == TODO)

-- But with parentheses, values are adjusted to one
local function single(x) return x end
assert(single((multi())) == TODO)

-- Short-circuit evaluation returns actual values
local function safe_divide(a, b)
    return b ~= 0 and a / b or nil
end
assert(safe_divide(10, 2) == TODO)
assert(safe_divide(10, 0) == TODO)

-- The # operator returns a number
assert(#"hello" == TODO)
assert(#{1, 2, 3} == TODO)
