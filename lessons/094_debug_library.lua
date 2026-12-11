-- Exercise 94: Debug Library — Inspection
-- 练习 94：调试库 —— 检查
-- The debug library provides functions for introspection.
-- 调试库提供了用于内省的函数。

-- debug.getinfo returns information about a function
-- debug.getinfo 返回关于函数的信息
local function sample_function() return 42 end

local info = debug.getinfo(sample_function)
assert(type(info) == TODO)
assert(info.what == TODO)      -- "Lua" for Lua functions / 对于 Lua 函数来说是 "Lua"
assert(info.nparams == TODO)   -- 0 parameters / 0 个参数

-- debug.getlocal gets the value of a local variable
-- debug.getlocal 获取局部变量的值
local function test_func()
    local x = 10
    local y = 20
    return x + y
end

-- We can inspect locals of a running function
-- 我们可以检查正在运行的函数的局部变量
local function inspect_locals()
    local a = 100
    local b = 200
    -- debug.getlocal(level, index) gets local at given stack level
    -- debug.getlocal(level, index) 获取给定栈层级上的局部变量
    local name1, val1 = debug.getlocal(1, 1)
    local name2, val2 = debug.getlocal(1, 2)
    return name1, val1, name2, val2
end

local n1, v1, n2, v2 = inspect_locals()
assert(n1 == TODO)
assert(v1 == TODO)
assert(n2 == TODO)
assert(v2 == TODO)

-- debug.traceback returns a stack trace
-- debug.traceback 返回调用栈回溯
local tb = debug.traceback()
assert(type(tb) == TODO)
assert(tb:find("debug") ~= nil)
