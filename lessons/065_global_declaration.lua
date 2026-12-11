-- Exercise 65: Lua 5.5 — Global Declaration Mode
-- 练习 65：Lua 5.5——全局声明模式
-- Lua 5.5 introduced 'global' declarations that change how
-- Lua 5.5 引入了 'global' 声明，它改变了
-- free names are resolved within a block.
-- 自由名称在代码块内的解析方式。

-- Outside any 'global' declaration, Lua is global-by-default.
-- 在任何 'global' 声明之外，Lua 默认使用全局变量。
-- All free names refer to global variables.
-- 所有自由名称都引用全局变量。
global_name = "I am global"

-- Inside a 'global' declaration, all free names must be declared.
-- 在 'global' 声明内部，所有自由名称都必须声明。
-- This makes it an error to use undeclared variables.
-- 这使得使用未声明的变量成为错误。
do
    global x
    x = "declared x"
    -- Using an undeclared name would be an error here
    -- 在这里使用未声明的名称会报错
    -- (e.g., 'y = 1' would fail because y is not declared)
    -- （例如，'y = 1' 会失败，因为 y 未声明）
end
-- assert works outside the global block
-- assert 在 global 块之外可以正常工作
assert(x == TODO)

-- The 'global' declaration only affects its block
-- 'global' 声明只影响它所在的块
assert(global_name == TODO)

-- Using 'global' to declare multiple globals
-- 使用 'global' 声明多个全局变量
do
    global count, message
    count = 0
    message = "initialized"
end

assert(count == TODO)
assert(message == TODO)
