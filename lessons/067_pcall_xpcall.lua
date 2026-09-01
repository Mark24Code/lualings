-- Exercise 67: pcall and xpcall
-- pcall calls a function in protected mode, catching errors.
-- xpcall is like pcall but with a custom error handler.

-- Basic pcall
local ok, result = pcall(function()
    return 42
end)
assert(ok == TODO)
assert(result == TODO)

-- pcall catching an error
local ok2, err = pcall(function()
    error("oops")
end)
assert(ok2 == TODO)
assert(type(err) == TODO)

-- pcall returns multiple values on success
local ok3, a, b, c = pcall(function()
    return 1, 2, 3
end)
assert(ok3 == TODO)
assert(a == TODO)
assert(b == TODO)
assert(c == TODO)

-- xpcall with error handler
local function handler(err)
    return "caught: " .. tostring(err)
end

local ok4, msg = xpcall(function()
    error("problem")
end, handler)
assert(ok4 == TODO)
assert(msg == TODO)

-- xpcall preserves the traceback
local ok5, traceback = xpcall(function()
    error("deep error")
end, function(err)
    return debug.traceback(err)
end)
assert(ok5 == TODO)
assert(traceback:find("deep error") ~= nil)
