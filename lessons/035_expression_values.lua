-- Exercise 35: Expression Values
-- 练习 35：表达式的值
-- In Lua, almost everything is an expression that returns a value.
-- 在 Lua 中，几乎所有东西都是会返回值的表达式。
-- Many constructs that are statements in other languages return values.
-- 许多在其他语言中属于语句的结构在 Lua 中会返回值。

-- and/or chains serve as conditional expressions (ternary-like)
-- and/or 链可充当条件表达式（类似三元运算）
local x = 10
local label = (x > 5) and "big" or "small"
assert(label == TODO)

-- The not operator returns a boolean
-- not 运算符返回布尔值
assert(not false == TODO)
assert(not true == TODO)

-- Multiple values in different contexts
-- 不同上下文中的多重值
local function multi() return 1, 2, 3 end

-- In a table: all values kept
-- 在表中：所有值都会被保留
local t = {multi(), "extra"}
assert(#t == TODO)

-- Function calls adjust to one value when not in last position
-- 当函数调用不在最后位置时，会被调整为单个值
local function identity(x) return x end
assert(identity(multi()) == TODO)

-- But with parentheses, values are adjusted to one
-- 但使用括号时，值会被调整为单个
local function single(x) return x end
assert(single((multi())) == TODO)

-- Short-circuit evaluation returns actual values
-- 短路求值返回实际的值
local function safe_divide(a, b)
    return b ~= 0 and a / b or nil
end
assert(safe_divide(10, 2) == TODO)
assert(safe_divide(10, 0) == TODO)

-- The # operator returns a number
-- # 运算符返回一个数值
assert(#"hello" == TODO)
assert(#{1, 2, 3} == TODO)
