-- Exercise 67: pcall and xpcall
-- 练习 67：pcall 与 xpcall
-- pcall calls a function in protected mode, catching errors.
-- pcall 以保护模式调用函数，捕获错误。
-- xpcall is like pcall but with a custom error handler.
-- xpcall 类似 pcall，但带有自定义错误处理器。

-- Basic pcall
-- 基本的 pcall
local ok, result = pcall(function()
    return 42
end)
assert(ok == TODO)
assert(result == TODO)

-- pcall catching an error
-- pcall 捕获错误
local ok2, err = pcall(function()
    error("oops")
end)
assert(ok2 == TODO)
assert(type(err) == TODO)

-- pcall returns multiple values on success
-- pcall 在成功时返回多个值
local ok3, a, b, c = pcall(function()
    return 1, 2, 3
end)
assert(ok3 == TODO)
assert(a == TODO)
assert(b == TODO)
assert(c == TODO)

-- xpcall with error handler
-- 带错误处理器的 xpcall
local function handler(err)
    return "caught: " .. tostring(err)
end

local ok4, msg = xpcall(function()
    error("problem")
end, handler)
assert(ok4 == TODO)
assert(msg == TODO)

-- xpcall preserves the traceback
-- xpcall 保留调用栈回溯
local ok5, traceback = xpcall(function()
    error("deep error")
end, function(err)
    return debug.traceback(err)
end)
assert(ok5 == TODO)
assert(traceback:find("deep error") ~= nil)
