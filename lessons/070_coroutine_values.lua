-- Exercise 70: Coroutine Values
-- 练习 70：协程的值
-- Values can be passed between resume and yield.
-- 值可以在 resume 与 yield 之间传递。

local co = coroutine.create(function(a, b)
    local c = coroutine.yield(a + b)   -- yield 3, receive 10 / 让出 3，接收 10
    local d = coroutine.yield(c * 2)   -- yield 20, receive 5 / 让出 20，接收 5
    return a + b + c + d              -- return 10+3+5 = 18 / 返回 10+3+5 = 18
end)

-- First resume passes arguments to the coroutine function
-- 第一次 resume 把参数传给协程函数
local ok, val = coroutine.resume(co, 1, 2)
assert(ok == TODO)
assert(val == TODO)  -- a + b = 3 / a + b = 3，结果为 3

-- Second resume: the yield returns 10, then we yield c*2 = 20
-- 第二次 resume：yield 返回 10，然后我们让出 c*2 = 20
ok, val = coroutine.resume(co, 10)
assert(ok == TODO)
assert(val == TODO)

-- Third resume: the yield returns 5, then we return 18
-- 第三次 resume：yield 返回 5，然后我们返回 18
ok, val = coroutine.resume(co, 5)
assert(ok == TODO)
assert(val == TODO)
