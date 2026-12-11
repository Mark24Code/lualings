-- Exercise 62: Module Pattern — Creating a Module
-- 练习 62：模块模式 —— 创建模块
-- Lua modules return a table containing their public API.
-- Lua 模块返回一个包含其公共 API 的表。
-- This exercise demonstrates the standard module pattern.
-- 本练习演示标准的模块模式。

local M = {}

-- Private state (not accessible from outside the module)
-- 私有状态（模块外部无法访问）
local private_counter = 0

-- Public functions
-- 公开函数
function M.increment(amount)
    amount = amount or 1
    private_counter = private_counter + amount
    return private_counter
end

function M.get_count()
    return private_counter
end

function M.reset()
    private_counter = 0
end

-- A module can also export constants
-- 模块也可以导出常量
M.PI = 3.14159265358979
M.VERSION = "1.0.0"

-- Verify the module works
-- 验证模块可以正常工作
assert(M.get_count() == TODO)
assert(M.increment() == TODO)
assert(M.increment(5) == TODO)
assert(M.get_count() == TODO)

assert(M.PI > TODO)
assert(M.VERSION == TODO)

-- In a real project, this would be at the end of mymodule.lua:
-- 在真实项目中，这行会位于 mymodule.lua 的末尾：
-- return M
-- （返回模块表 M）
