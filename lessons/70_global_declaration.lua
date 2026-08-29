-- Exercise 70: Lua 5.5 — Global Declaration Mode
-- Lua 5.5 introduced 'global' declarations that change how
-- free names are resolved within a block.

-- Outside any 'global' declaration, Lua is global-by-default.
-- All free names refer to global variables.
global_name = "I am global"

-- Inside a 'global' declaration, all free names must be declared.
-- This makes it an error to use undeclared variables.
do
    global x
    x = "declared x"
    -- Using an undeclared name would be an error here
    -- (e.g., 'y = 1' would fail because y is not declared)
end
-- assert works outside the global block
assert(x == TODO)

-- The 'global' declaration only affects its block
assert(global_name == TODO)

-- Using 'global' to declare multiple globals
do
    global count, message
    count = 0
    message = "initialized"
end

assert(count == TODO)
assert(message == TODO)
