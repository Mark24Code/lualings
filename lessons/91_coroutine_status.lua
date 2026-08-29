-- Exercise 91: Lua 5.5 — Coroutine Status and Inspection
-- Lua 5.5 provides coroutine.running() and coroutine.isyieldable().

-- coroutine.running() returns the current coroutine and whether it's the main thread
local main_co, is_main = coroutine.running()
assert(type(main_co) == TODO)
assert(is_main == TODO)

-- Inside a coroutine, it returns the coroutine itself
local co = coroutine.create(function()
    local running, is_main_thread = coroutine.running()
    return running, is_main_thread
end)

local ok, running, is_main_thread = coroutine.resume(co)
assert(ok == TODO)
assert(running == TODO)
assert(is_main_thread == TODO)

-- coroutine.isyieldable() checks if the current coroutine can yield
local co2 = coroutine.create(function()
    return coroutine.isyieldable()
end)

local ok, result = coroutine.resume(co2)
assert(ok == TODO)
assert(result == TODO)

-- You cannot yield from the main thread
local ok2, err = pcall(coroutine.yield)
assert(ok2 == TODO)

-- coroutine.status shows the state
local co3 = coroutine.create(function() end)
assert(coroutine.status(co3) == TODO)
coroutine.resume(co3)
assert(coroutine.status(co3) == TODO)
