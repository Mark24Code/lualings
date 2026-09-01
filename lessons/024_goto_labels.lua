-- Exercise 24: goto and Labels
-- Lua supports goto statements with labels.
-- Labels are declared as ::name:: and make control flow explicit.

-- Basic goto
local x = 0
::start::
x = x + 1
if x < 5 then
    goto start
end
assert(x == TODO)

-- Labels can be used for early exit from nested blocks
local result
do
    for i = 1, 100 do
        if i == 42 then
            result = i
            goto done
        end
    end
    ::done::
end
assert(result == TODO)

-- goto can skip to a later label
local v = 0
::again::
v = v + 1
if v < 3 then
    goto again
end
::skip::
assert(v == TODO)
