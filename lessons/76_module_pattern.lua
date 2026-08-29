-- Exercise 76: Module Pattern — Creating a Module
-- Lua modules return a table containing their public API.
-- This exercise demonstrates the standard module pattern.

local M = {}

-- Private state (not accessible from outside the module)
local private_counter = 0

-- Public functions
function M.increment(amount)
    amount = amount or 1
    private_counter = private_counter + amount
    return private_counter
end

function M.get_count()
    return private_counter
end

function M.reset()
    private_counter = 0
end

-- A module can also export constants
M.PI = 3.14159265358979
M.VERSION = "1.0.0"

-- Verify the module works
assert(M.get_count() == TODO)
assert(M.increment() == TODO)
assert(M.increment(5) == TODO)
assert(M.get_count() == TODO)

assert(M.PI > TODO)
assert(M.VERSION == TODO)

-- In a real project, this would be at the end of mymodule.lua:
-- return M
