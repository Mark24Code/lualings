-- Exercise 51: Coroutine Basics
-- Coroutines are cooperative threads — they yield control explicitly.

local co = coroutine.create(function()
    coroutine.yield(10)
    coroutine.yield(20)
    return 30
end)

-- resume starts/resumes the coroutine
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
assert(coroutine.status(co) == TODO)

-- Resuming a dead coroutine fails
ok, value = coroutine.resume(co)
assert(ok == TODO)
