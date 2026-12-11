-- Exercise 68: Error Objects and Tracebacks
-- 练习 68：错误对象与调用栈回溯
-- Error objects can be any value (not just strings).
-- 错误对象可以是任何值（不仅是字符串）。
-- debug.traceback() provides a stack trace for debugging.
-- debug.traceback() 提供用于调试的调用栈回溯。

-- Non-string error objects
-- 非字符串的错误对象
local ok, err = pcall(function()
    error({ code = 404, message = "not found" })
end)
assert(ok == TODO)
assert(err.code == TODO)
assert(err.message == TODO)

-- Collecting a traceback via xpcall handler
-- 通过 xpcall 处理器收集调用栈回溯
local function deep_function()
    error("something broke")
end

local function middle_function()
    deep_function()
end

local function top_function()
    middle_function()
end

local ok2, err2, traceback_msg
ok2 = xpcall(top_function, function(e)
    err2 = e
    traceback_msg = debug.traceback()
    return e
end)
assert(ok2 == TODO)

-- Traceback contains function names from the call stack
-- 调用栈回溯包含调用栈中的函数名
assert(traceback_msg:find("deep_function") ~= nil)
assert(traceback_msg:find("middle_function") ~= nil)

-- debug.traceback() with a message argument
-- 带消息参数的 debug.traceback()
local tb = debug.traceback("start here")
assert(tb:find("start here") ~= nil)
