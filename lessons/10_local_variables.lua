-- Exercise 10: Local Variables
-- Variables in Lua are global by default.
-- Use 'local' to create variables with limited scope.

-- This is a global variable
global_var = "I am global"

-- This is a local variable
local local_var = "I am local"

-- TODO: Predict what happens in each block.
do
    local inner = "inner value"
    assert(global_var == TODO)
    assert(local_var == TODO)
    assert(inner == TODO)
end

-- After the block, 'inner' is no longer accessible.
-- Uncommenting the next line would cause an error:
-- print(inner)

-- A new block can define a new local with the same name
do
    local local_var = "overridden"
    assert(local_var == TODO)
end

-- The original local_var is still accessible here
assert(local_var == TODO)
