-- Exercise 34: Short-Circuit Evaluation
-- 练习 34：短路求值
-- Lua's 'and' and 'or' operators short-circuit:
-- Lua 的 'and' 和 'or' 运算符会短路：
-- they return one of their operands without evaluating the other.
-- 它们返回其中一个操作数，而不对另一个求值。

-- 'and' returns the first false value, or the last value if all true
-- 'and' 返回第一个假值；如果都为真，则返回最后一个值
assert(("hello" and 42) == TODO)
assert((false and "never") == TODO)
assert((nil and "never") == TODO)
assert(("a" and "b" and "c") == TODO)

-- 'or' returns the first true value, or the last value if all false
-- 'or' 返回第一个真值；如果都为假，则返回最后一个值
assert((true or "never") == TODO)
assert(("value" or "default") == TODO)
assert((nil or "default") == TODO)
assert((false or nil or "fallback") == TODO)

-- Idiomatic Lua patterns using 'or' for defaults
-- 使用 'or' 提供默认值的惯用 Lua 写法
local function greet(name)
    return "Hello, " .. (name or "World") .. "!"
end
assert(greet("Alice") == TODO)
assert(greet(nil) == TODO)

-- Idiomatic Lua pattern using 'and' for conditionals
-- 使用 'and' 实现条件判断的惯用 Lua 写法
local function safe_divide(a, b)
    return b ~= 0 and (a / b) or nil
end
assert(safe_divide(10, 2) == TODO)
assert(safe_divide(10, 0) == TODO)
