-- Exercise 78: warn() Function (Lua 5.4+)
-- warn() produces warning messages without interrupting execution.
-- Unlike error(), warn() continues execution.

-- Basic warning
warn("This is a warning")
warn("This is ", "another ", "warning")

-- Warnings go to stderr by default
-- Control the warning system with @set and @ disable
local ok = pcall(warn, "@on")
assert(ok == TODO)

local ok2 = pcall(warn, "enabled warning")
assert(ok2 == TODO)

local ok3 = pcall(warn, "@disable")
assert(ok3 == TODO)

-- After disabling, warnings are silently ignored
warn("This should be silent")

-- Re-enable
warn("@on")
warn("This warning is visible")
