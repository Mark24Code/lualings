-- Exercise 60: The require Function
-- 练习 60：require 函数
-- require loads and initializes a module, returning its return value.
-- require 加载并初始化一个模块，返回其返回值。
-- Modules are cached: require only runs the module file once.
-- 模块会被缓存：require 只会运行模块文件一次。

-- require uses package.path to find Lua modules
-- require 使用 package.path 查找 Lua 模块
local math = require("math")
assert(type(math) == TODO)
assert(math.pi == TODO)

-- The returned value is cached
-- 返回的值会被缓存
local math2 = require("math")
assert(math == math2)

-- require returns whatever the module returns
-- require 返回模块所返回的任何内容
local string_mod = require("string")
assert(type(string_mod) == TODO)

-- For standard libraries, require returns the library table
-- 对于标准库，require 返回库表
local table_mod = require("table")
assert(type(table_mod.insert) == TODO)

-- You can alias modules
-- 你可以给模块起别名
local io_mod = require("io")
assert(io_mod == io)
