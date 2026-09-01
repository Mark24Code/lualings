-- Exercise 30: Lexical Scope and Blocks
-- Lua is lexically scoped: a variable's scope starts after its
-- declaration and ends at the last non-void statement of the
-- innermost block containing the declaration.

-- A function can access local variables from its enclosing scope.
local multiplier = 10

local function multiply(x)
    return x * multiplier
end

assert(multiply(5) == TODO)

-- Each loop iteration creates a new 'i' (the loop variable is local)
local closures = {}
for i = 1, 3 do
    closures[i] = function() return i end
end

assert(closures[1]() == TODO)
assert(closures[2]() == TODO)
assert(closures[3]() == TODO)

-- Shadowing: the inner local hides the outer one
local x = "outer"
do
    local x = "inner"
    assert(x == TODO)
end
assert(x == TODO)
