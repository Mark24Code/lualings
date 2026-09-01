-- Exercise 61: Modules and Return Values
-- A Lua module is a file that returns a table with its public API.
-- The return value of require() is whatever the module returns.

-- This exercise uses a local helper module (defined inline).
local mymodule = {}

function mymodule.greet(name)
    return "Hello, " .. name .. "!"
end

function mymodule.add(a, b)
    return a + b
end

-- In a real project, mymodule.lua would contain:
--   local M = {}
--   function M.greet(name) ... end
--   return M

assert(mymodule.greet("World") == TODO)
assert(mymodule.add(2, 3) == TODO)

-- A module can return any value, not just a table
local constants = {}
constants.PI = 3.14159
constants.E = 2.71828

assert(constants.PI == TODO)
assert(constants.E == TODO)
