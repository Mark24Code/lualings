-- Exercise 61: Modules and Return Values
-- 练习 61：模块与返回值
-- A Lua module is a file that returns a table with its public API.
-- Lua 模块是一个返回包含其公共 API 的表的文件。
-- The return value of require() is whatever the module returns.
-- require() 的返回值就是模块所返回的内容。

-- This exercise uses a local helper module (defined inline).
-- 本练习使用一个局部辅助模块（内联定义）。
local mymodule = {}

function mymodule.greet(name)
    return "Hello, " .. name .. "!"
end

function mymodule.add(a, b)
    return a + b
end

-- In a real project, mymodule.lua would contain:
-- 在真实项目中，mymodule.lua 会包含：
--   local M = {}
--   （定义局部表 M）
--   function M.greet(name) ... end
--   （定义公开函数 M.greet）
--   return M
--   （返回模块表 M）

assert(mymodule.greet("World") == TODO)
assert(mymodule.add(2, 3) == TODO)

-- A module can return any value, not just a table
-- 模块可以返回任何值，而不仅仅是表
local constants = {}
constants.PI = 3.14159
constants.E = 2.71828

assert(constants.PI == TODO)
assert(constants.E == TODO)
