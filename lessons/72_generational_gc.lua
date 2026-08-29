-- Exercise 72: Lua 5.5 — Generational GC
-- Lua 5.5 supports generational garbage collection mode.

-- The default mode is generational in Lua 5.5
assert(collectgarbage("isrunning") == TODO)

-- collectgarbage("generational") switches to generational mode
collectgarbage("generational")
assert(collectgarbage("isrunning") == TODO)

-- Switch back to incremental mode
collectgarbage("incremental")
assert(collectgarbage("isrunning") == TODO)

-- You can tune GC parameters
local pause = collectgarbage("setpause", 100)
assert(type(pause) == TODO)

local stepmul = collectgarbage("setstepmul", 200)
assert(type(stepmul) == TODO)

-- Reset to defaults
collectgarbage("setpause", 100)
collectgarbage("setstepmul", 200)

-- GC statistics
local count = collectgarbage("count")
assert(count > TODO)

collectgarbage("collect")
local count2 = collectgarbage("count")
assert(type(count2) == TODO)
