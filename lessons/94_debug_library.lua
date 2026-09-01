-- Exercise 94: Debug Library — Inspection
-- The debug library provides functions for introspection.

-- debug.getinfo returns information about a function
local function sample_function() return 42 end

local info = debug.getinfo(sample_function)
assert(type(info) == TODO)
assert(info.what == TODO)      -- "Lua" for Lua functions
assert(info.nparams == TODO)   -- 0 parameters

-- debug.getlocal gets the value of a local variable
local function test_func()
    local x = 10
    local y = 20
    return x + y
end

-- We can inspect locals of a running function
local function inspect_locals()
    local a = 100
    local b = 200
    -- debug.getlocal(level, index) gets local at given stack level
    local name1, val1 = debug.getlocal(1, 1)
    local name2, val2 = debug.getlocal(1, 2)
    return name1, val1, name2, val2
end

local n1, v1, n2, v2 = inspect_locals()
assert(n1 == TODO)
assert(v1 == TODO)
assert(n2 == TODO)
assert(v2 == TODO)

-- debug.traceback returns a stack trace
local tb = debug.traceback()
assert(type(tb) == TODO)
assert(tb:find("debug") ~= nil)
