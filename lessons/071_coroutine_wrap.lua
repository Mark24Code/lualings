-- Exercise 71: coroutine.wrap
-- wrap creates a coroutine but returns a callable function instead of a thread.
-- The function resumes the coroutine; errors propagate to the caller.

local gen = coroutine.wrap(function()
    coroutine.yield("first")
    coroutine.yield("second")
    return "third"
end)

assert(gen() == TODO)
assert(gen() == TODO)
assert(gen() == TODO)

-- wrap does NOT return the boolean status code (unlike resume)
-- It returns values directly
local gen2 = coroutine.wrap(function(a, b)
    local c = coroutine.yield(a + b)
    return c * 10
end)

assert(gen2(3, 4) == TODO)    -- yields 7
assert(gen2(5) == TODO)       -- resumes with 5, returns 50

-- Errors in wrapped coroutines propagate immediately
local gen3 = coroutine.wrap(function()
    error("boom")
end)

local ok, err = pcall(gen3)
assert(ok == TODO)
assert(tostring(err):find("boom") ~= nil)
