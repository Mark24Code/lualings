-- Exercise 93: Lua 5.5 — Debug Library — Hooks
-- debug.sethook sets hooks that are called during execution.

local call_count = 0
local line_count = 0

debug.sethook(function(event)
    if event == "call" then
        call_count = call_count + 1
    elseif event == "line" then
        line_count = line_count + 1
    end
end, "cl")  -- call and line events

-- A function that generates some events
local function sample()
    local x = 1
    local y = 2
    return x + y
end

local result = sample()
debug.sethook()  -- clear hooks

assert(result == TODO)
assert(call_count >= TODO)
assert(line_count >= TODO)

-- Return hook
local returns = 0
debug.sethook(function(event)
    if event == "return" then
        returns = returns + 1
    end
end, "r")

sample()
debug.sethook()

assert(returns >= TODO)
