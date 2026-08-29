-- Exercise 81: Lua 5.5 — Warn Function Customization
-- In Lua 5.5, warn messages can be customized with @ character prefixes.

-- @on enables warnings
-- @disable disables warnings
-- @OFF disables all warnings

local warnings_received = {}

warn("@on")
warn("test warning 1")
warn("test warning 2")

-- Check that warnings were emitted (they go to stderr)
assert(type(warn) == TODO)

-- The warn function returns nothing
local result = warn("@disable")
assert(result == TODO)

-- After disabling, no warnings are emitted
warn("this should be silent")

warn("@on")
warn("this is visible")
