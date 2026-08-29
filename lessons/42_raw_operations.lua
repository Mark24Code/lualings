-- Exercise 42: rawget, rawset, rawequal, rawlen
-- These functions bypass metamethods for direct table access.

local t = {}
setmetatable(t, {
    __index = function(_, key)
        return "meta:" .. key
    end,
    __newindex = function(_, key, value)
        error("Cannot set " .. key)
    end,
    __len = function()
        return 42
    end
})

-- rawget bypasses __index
assert(rawget(t, "anything") == TODO)
assert(t.anything == TODO)  -- triggers __index

-- rawset bypasses __newindex
rawset(t, "x", 10)
assert(t.x == TODO)  -- rawget returns 10
assert(rawget(t, "x") == TODO)

-- rawequal tests identity without metamethods
local a = {1, 2, 3}
local b = {1, 2, 3}
assert((a == b) == TODO)       -- might use __eq
assert(rawequal(a, b) == TODO) -- always checks identity

-- rawlen bypasses __len
local arr = {1, 2, 3}
assert(rawlen(arr) == TODO)
assert(#arr == TODO)
