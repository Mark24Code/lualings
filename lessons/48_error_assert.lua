-- Exercise 48: error and assert
-- error() raises an error (never returns normally).
-- assert() raises an error if its first argument is false/nil.

-- assert with a true condition does nothing
assert(1 == 1)
assert(true)

-- assert with a false/nil condition raises an error
local ok, err = pcall(function()
    assert(false, "something went wrong")
end)
assert(ok == TODO)
assert(err:find("something went wrong") ~= nil)

-- error() with a message
local ok2, err2 = pcall(function()
    error("fatal error")
end)
assert(ok2 == TODO)
assert(type(err2) == TODO)

-- error with a level argument controls the error location
-- level 1 (default) points to the error() call
-- level 2 points to the function calling error()
-- level 0 suppresses the location info
local ok3, err3 = pcall(function()
    error("no location", 0)
end)
assert(ok3 == TODO)
assert(not err3:match(":%d+:"))  -- no file:line info
