-- Exercise 87: Warning Control Directives (Lua 5.4+)
-- warn() supports special @ directives to control warning behavior.

-- @on enables warnings (they are on by default)
warn("@on")
warn("this warning is visible")

-- @off disables warnings
warn("@off")

-- After @off, warnings are silently ignored
warn("this warning is NOT visible")

-- @on re-enables warnings
warn("@on")
warn("this warning is visible again")

-- The @off/@on mechanism lets you temporarily suppress warnings
-- in code that intentionally triggers them.
-- For example, testing deprecated API usage:
local function deprecated_function()
    warn("@off")
    -- ... code that triggers warnings ...
    warn("@on")
    return "result"
end

-- No warnings should appear during deprecated_function call
local result = deprecated_function()
assert(result == TODO)
