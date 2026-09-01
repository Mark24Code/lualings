-- Exercise 88: Garbage Collection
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

-- Check if GC is running
local is_running = collectgarbage("isrunning")
assert(type(is_running) == TODO)

-- GC counts
local mem = collectgarbage("count")
assert(mem > 0)
