-- Exercise 86: warn() Function (Lua 5.4+)
-- 练习 86：warn() 函数（Lua 5.4+）
-- warn() produces warning messages without interrupting execution.
-- warn() 产生警告信息而不中断执行。
-- Unlike error(), warn() continues execution normally.
-- 与 error() 不同，warn() 会正常继续执行。

-- Basic warning — prints to stderr
-- 基本警告 — 输出到 stderr
warn("This is a warning")

-- Multiple arguments are concatenated
-- 多个参数会被拼接起来
warn("Warning: ", "multiple ", "parts")

-- warn() returns nil (it has no return value)
-- warn() 返回 nil（它没有返回值）
local result = warn("test")
assert(result == TODO)

-- Warnings go to stderr, not stdout
-- 警告输出到 stderr，而不是 stdout
-- Run this exercise and you'll see warnings on stderr
-- 运行本练习，你会看到警告出现在 stderr 上

-- Unlike error(), execution continues after warn()
-- 与 error() 不同，warn() 之后执行会继续
warn("before error")
-- (no error happens, warn just logs)
-- （不会发生错误，warn 只是记录日志）
warn("after warn")
