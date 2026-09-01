-- Exercise 86: warn() Function (Lua 5.4+)
-- warn() produces warning messages without interrupting execution.
-- Unlike error(), warn() continues execution normally.

-- Basic warning — prints to stderr
warn("This is a warning")

-- Multiple arguments are concatenated
warn("Warning: ", "multiple ", "parts")

-- warn() returns nil (it has no return value)
local result = warn("test")
assert(result == TODO)

-- Warnings go to stderr, not stdout
-- Run this exercise and you'll see warnings on stderr

-- Unlike error(), execution continues after warn()
warn("before error")
-- (no error happens, warn just logs)
warn("after warn")
