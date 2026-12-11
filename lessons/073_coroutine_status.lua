-- Exercise 73: Lua 5.5 — Coroutine Status and Inspection
-- 练习 73：Lua 5.5——协程状态与检查
-- Lua 5.5 provides coroutine.running() and coroutine.isyieldable().
-- Lua 5.5 提供了 coroutine.running() 和 coroutine.isyieldable()。

-- coroutine.running() returns the current coroutine and whether it's the main thread
-- coroutine.running() 返回当前协程以及它是否为主线程
local main_co, is_main = coroutine.running()
assert(type(main_co) == TODO)
assert(is_main == TODO)

-- Inside a coroutine, it returns the coroutine itself
-- 在协程内部，它返回该协程本身
local co = coroutine.create(function()
    local running, is_main_thread = coroutine.running()
    return running, is_main_thread
end)

local ok, running, is_main_thread = coroutine.resume(co)
assert(ok == TODO)
assert(running == TODO)
assert(is_main_thread == TODO)

-- coroutine.isyieldable() checks if the current coroutine can yield
-- coroutine.isyieldable() 检查当前协程是否可以让出
local co2 = coroutine.create(function()
    return coroutine.isyieldable()
end)

local ok, result = coroutine.resume(co2)
assert(ok == TODO)
assert(result == TODO)

-- You cannot yield from the main thread
-- 你不能从主线程让出
local ok2, err = pcall(coroutine.yield)
assert(ok2 == TODO)

-- coroutine.status shows the state
-- coroutine.status 显示状态
local co3 = coroutine.create(function() end)
assert(coroutine.status(co3) == TODO)
coroutine.resume(co3)
assert(coroutine.status(co3) == TODO)
