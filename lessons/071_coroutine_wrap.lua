-- Exercise 71: coroutine.wrap
-- 练习 71：coroutine.wrap
-- wrap creates a coroutine but returns a callable function instead of a thread.
-- wrap 创建一个协程，但返回一个可调用的函数而不是线程。
-- The function resumes the coroutine; errors propagate to the caller.
-- 该函数会恢复协程；错误会传播给调用者。

local gen = coroutine.wrap(function()
    coroutine.yield("first")
    coroutine.yield("second")
    return "third"
end)

assert(gen() == TODO)
assert(gen() == TODO)
assert(gen() == TODO)

-- wrap does NOT return the boolean status code (unlike resume)
-- wrap 不返回布尔状态码（与 resume 不同）
-- It returns values directly
-- 它直接返回值
local gen2 = coroutine.wrap(function(a, b)
    local c = coroutine.yield(a + b)
    return c * 10
end)

assert(gen2(3, 4) == TODO)    -- yields 7 / 让出 7
assert(gen2(5) == TODO)       -- resumes with 5, returns 50 / 以 5 恢复，返回 50

-- Errors in wrapped coroutines propagate immediately
-- 被包装的协程中的错误会立即传播
local gen3 = coroutine.wrap(function()
    error("boom")
end)

local ok, err = pcall(gen3)
assert(ok == TODO)
assert(tostring(err):find("boom") ~= nil)
