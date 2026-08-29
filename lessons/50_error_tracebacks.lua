-- Exercise 50: Error Objects and Tracebacks
-- Error objects can be any value (not just strings).
-- debug.traceback() provides a stack trace for debugging.

-- Non-string error objects
local ok, err = pcall(function()
    error({ code = 404, message = "not found" })
end)
assert(ok == TODO)
assert(err.code == TODO)
assert(err.message == TODO)

-- Collecting a traceback
local function deep_function()
    error("something broke")
end

local function middle_function()
    deep_function()
end

local function top_function()
    middle_function()
end

local ok2, err2, traceback
ok2, err2 = xpcall(top_function, function(e)
    return e, debug.traceback()
end)
assert(ok2 == TODO)

-- Traceback contains function names
assert(traceback:find("deep_function") ~= nil)
assert(traceback:find("middle_function") ~= nil)
assert(traceback:find("top_function") ~= nil)

-- debug.traceback() with a message argument
local tb = debug.traceback("start here")
assert(tb:find("start here") ~= nil)
