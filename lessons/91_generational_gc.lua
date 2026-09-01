-- Exercise 91: Lua 5.5 — Generational GC
-- Lua 5.5 supports generational garbage collection mode.

-- The default mode is generational in Lua 5.5
assert(collectgarbage("isrunning") == TODO)

-- collectgarbage("generational") switches to generational mode
collectgarbage("generational")
assert(collectgarbage("isrunning") == TODO)

-- Switch back to incremental mode
collectgarbage("incremental")
assert(collectgarbage("isrunning") == TODO)

-- You can tune GC parameters with collectgarbage("param", name, value)
local pause = collectgarbage("param", "pause", 100)
assert(type(pause) == TODO)

local stepmul = collectgarbage("param", "stepmul", 200)
assert(type(stepmul) == TODO)

-- Reset to defaults
collectgarbage("param", "pause", 100)
collectgarbage("param", "stepmul", 200)

-- GC statistics
local count = collectgarbage("count")
assert(count > TODO)

collectgarbage("collect")
local count2 = collectgarbage("count")
assert(type(count2) == TODO)
