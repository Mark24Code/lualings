-- Exercise 69: Coroutine Basics
-- 练习 69：协程基础
-- Coroutines are cooperative threads — they yield control explicitly.
-- 协程是协作式线程——它们显式地让出控制权。

local co = coroutine.create(function()
    coroutine.yield(10)
    coroutine.yield(20)
    return 30
end)

-- resume starts/resumes the coroutine
-- resume 启动或恢复协程
local ok, value = coroutine.resume(co)
assert(ok == TODO)
assert(value == TODO)
assert(coroutine.status(co) == TODO)

ok, value = coroutine.resume(co)
assert(ok == TODO)
assert(value == TODO)

ok, value = coroutine.resume(co)
assert(ok == TODO)
assert(value == TODO)

-- After return, the coroutine is dead
-- return 之后，协程处于死亡状态
assert(coroutine.status(co) == TODO)

-- Resuming a dead coroutine fails
-- 恢复一个已死亡的协程会失败
ok, value = coroutine.resume(co)
assert(ok == TODO)
