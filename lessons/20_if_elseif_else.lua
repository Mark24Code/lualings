-- Exercise 20: if/elseif/else
-- Lua's conditional structure uses if...then...elseif...else...end.
-- Any value that is not nil or false is considered true.

local x = 10

-- Basic if
if x > 5 then
    x = x * 2
end
assert(x == TODO)

-- if/else
local y = 3
if y > 5 then
    y = "big"
else
    y = "small"
end
assert(y == TODO)

-- if/elseif/else chain
local z = 15
local label
if z < 10 then
    label = "low"
elseif z < 20 then
    label = "medium"
else
    label = "high"
end
assert(label == TODO)

-- Truthiness: 0 and "" are true!
if 0 then
    assert(true)
end
if "" then
    assert(true)
end
