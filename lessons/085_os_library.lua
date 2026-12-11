-- Exercise 85: Standard Library — os
-- 练习 85：标准库 — os
-- Lua's os library provides operating system facilities.
-- Lua 的 os 库提供操作系统相关功能。

-- Time functions
-- 时间函数
assert(type(os.time()) == TODO)
assert(os.time() > TODO)

-- os.clock returns CPU time used by the program
-- os.clock 返回程序使用的 CPU 时间
local start = os.clock()
-- do some work
-- 做一些工作
local sum = 0
for i = 1, 1000000 do sum = sum + i end
local elapsed = os.clock() - start
assert(elapsed >= TODO)

-- Date formatting
-- 日期格式化
local date_str = os.date("%Y-%m-%d")
assert(type(date_str) == TODO)
assert(date_str:match("^%d%d%d%d%-%d%d%-%d%d$") ~= nil)

-- os.execute for running shell commands
-- os.execute 用于运行 shell 命令
local exit_type, code = os.execute("true")
assert(exit_type == TODO)
assert(code == TODO)

-- Environment variables
-- 环境变量
local path = os.getenv("PATH")
assert(type(path) == TODO)

-- Temporary files
-- 临时文件
local tmp = os.tmpname()
assert(type(tmp) == TODO)
os.remove(tmp)
