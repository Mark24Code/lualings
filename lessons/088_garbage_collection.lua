-- Exercise 88: Garbage Collection
-- 练习 88：垃圾回收
-- Lua manages memory automatically with a garbage collector.
-- Lua 通过垃圾回收器自动管理内存。

-- collectgarbage controls the garbage collector
-- collectgarbage 控制垃圾回收器
assert(type(collectgarbage) == TODO)

-- Get current memory usage (in KB)
-- 获取当前内存用量（单位：KB）
local before = collectgarbage("count")
assert(type(before) == TODO)

-- Create many tables to trigger GC
-- 创建大量表以触发垃圾回收
local t = {}
for i = 1, 10000 do
    t[i] = { i, i * 2, tostring(i) }
end

-- Force a full collection cycle
-- 强制执行一次完整的回收周期
collectgarbage("collect")

local after = collectgarbage("count")
assert(after >= TODO)  -- some memory used / 已使用一些内存

-- Clear references — objects become collectible
-- 清除引用 —— 对象变得可回收
t = nil
collectgarbage("collect")

-- Check if GC is running
-- 检查垃圾回收器是否正在运行
local is_running = collectgarbage("isrunning")
assert(type(is_running) == TODO)

-- GC counts
-- 垃圾回收计数
local mem = collectgarbage("count")
assert(mem > 0)
