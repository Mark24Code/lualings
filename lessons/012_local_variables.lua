-- Exercise 12: Local Variables
-- 练习 12：局部变量
-- Variables in Lua are global by default.
-- Lua 中的变量默认是全局的。
-- Use 'local' to create variables with limited scope.
-- 使用 'local' 创建作用域受限的变量。

-- This is a global variable
-- 这是一个全局变量
global_var = "I am global"

-- This is a local variable
-- 这是一个局部变量
local local_var = "I am local"

-- TODO: Predict what happens in each block.
-- TODO：预测每个代码块中会发生什么。
do
    local inner = "inner value"
    assert(global_var == "I am global")
    assert(local_var == "I am local")
    assert(inner == "inner value")
end

-- After the block, 'inner' is no longer accessible.
-- 代码块结束后，'inner' 不再可访问。
-- Uncommenting the next line would cause an error:
-- 取消注释下一行会导致错误：
-- print(inner)
-- 打印 inner

-- A new block can define a new local with the same name
-- 新的代码块可以定义同名的新局部变量
do
    local local_var = "overridden"
    assert(local_var == "overridden")
end

-- The original local_var is still accessible here
-- 原来的 local_var 在这里仍然可访问
assert(local_var == "I am local")
