-- Exercise 67: Garbage Collection
-- Lua manages memory automatically with a garbage collector.

-- collectgarbage controls the garbage collector
assert(type(collectgarbage) == TODO)

-- Get current memory usage (in KB)
local before = collectgarbage("count")
assert(type(before) == TODO)

-- Create many tables to trigger GC
local t = {}
for i = 1, 10000 do
    t[i] = { i, i * 2, tostring(i) }
end

-- Force a full collection cycle
collectgarbage("collect")

local after = collectgarbage("count")
assert(after >= TODO)  -- some memory used

-- Clear references — objects become collectible
t = nil
collectgarbage("collect")

-- Check if generation mode is available (Lua 5.4+)
local gen_mode = collectgarbage("isrunning")
assert(type(gen_mode) == TODO)

-- GC counts
local mem = collectgarbage("count")
assert(mem > 0)
