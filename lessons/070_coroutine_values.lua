-- Exercise 70: Coroutine Values
-- Values can be passed between resume and yield.

local co = coroutine.create(function(a, b)
    local c = coroutine.yield(a + b)   -- yield 3, receive 10
    local d = coroutine.yield(c * 2)   -- yield 20, receive 5
    return a + b + c + d              -- return 10+3+5 = 18
end)

-- First resume passes arguments to the coroutine function
local ok, val = coroutine.resume(co, 1, 2)
assert(ok == TODO)
assert(val == TODO)  -- a + b = 3

-- Second resume: the yield returns 10, then we yield c*2 = 20
ok, val = coroutine.resume(co, 10)
assert(ok == TODO)
assert(val == TODO)

-- Third resume: the yield returns 5, then we return 18
ok, val = coroutine.resume(co, 5)
assert(ok == TODO)
assert(val == TODO)
