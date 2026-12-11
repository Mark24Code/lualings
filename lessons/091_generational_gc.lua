-- Exercise 91: Lua 5.5 — Generational GC
-- 练习 91：Lua 5.5 —— 分代垃圾回收
-- Lua 5.5 supports generational garbage collection mode.
-- Lua 5.5 支持分代垃圾回收模式。

-- The default mode is generational in Lua 5.5
-- 在 Lua 5.5 中，默认模式是分代模式
assert(collectgarbage("isrunning") == TODO)

-- collectgarbage("generational") switches to generational mode
-- collectgarbage("generational") 切换到分代模式
collectgarbage("generational")
assert(collectgarbage("isrunning") == TODO)

-- Switch back to incremental mode
-- 切换回增量模式
collectgarbage("incremental")
assert(collectgarbage("isrunning") == TODO)

-- You can tune GC parameters with collectgarbage("param", name, value)
-- 可以用 collectgarbage("param", name, value) 调整垃圾回收参数
local pause = collectgarbage("param", "pause", 100)
assert(type(pause) == TODO)

local stepmul = collectgarbage("param", "stepmul", 200)
assert(type(stepmul) == TODO)

-- Reset to defaults
-- 重置为默认值
collectgarbage("param", "pause", 100)
collectgarbage("param", "stepmul", 200)

-- GC statistics
-- 垃圾回收统计信息
local count = collectgarbage("count")
assert(count > TODO)

collectgarbage("collect")
local count2 = collectgarbage("count")
assert(type(count2) == TODO)
