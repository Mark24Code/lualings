-- Exercise 30: Lexical Scope and Blocks
-- 练习 30：词法作用域与代码块
-- Lua is lexically scoped: a variable's scope starts after its
-- Lua 采用词法作用域：变量的作用域从其
-- declaration and ends at the last non-void statement of the
-- 声明之后开始，到最后一个非空语句为止，该语句位于
-- innermost block containing the declaration.
-- 包含该声明的最内层代码块中。

-- A function can access local variables from its enclosing scope.
-- 函数可以访问其外围作用域中的局部变量。
local multiplier = 10

local function multiply(x)
    return x * multiplier
end

assert(multiply(5) == TODO)

-- Each loop iteration creates a new 'i' (the loop variable is local)
-- 每次循环迭代都会创建新的 'i'（循环变量是局部的）
local closures = {}
for i = 1, 3 do
    closures[i] = function() return i end
end

assert(closures[1]() == TODO)
assert(closures[2]() == TODO)
assert(closures[3]() == TODO)

-- Shadowing: the inner local hides the outer one
-- 遮蔽：内层局部变量隐藏外层的同名变量
local x = "outer"
do
    local x = "inner"
    assert(x == TODO)
end
assert(x == TODO)
