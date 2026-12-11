-- Exercise 28: Return Value Adjustment
-- 练习 28：返回值调整
-- Lua adjusts the number of values in specific contexts.
-- Lua 在特定上下文中会调整值的数量。

local function multi()
    return 1, 2, 3
end

-- When NOT the last expression, only the first value is used
-- 当不是最后一个表达式时，只使用第一个值
local a = multi()
assert(a == TODO)

-- When the LAST expression, all values are kept
-- 当是最后一个表达式时，所有值都会被保留
local p, q = 10, multi()
assert(p == TODO)
assert(q == TODO)

-- In a return statement, all values are returned
-- 在 return 语句中，所有值都会被返回
local function wrapper()
    return multi()
end
local r, s, t = wrapper()
assert(r == TODO)
assert(s == TODO)
assert(t == TODO)

-- But if there's a comma after, only first value is used
-- 但如果在后面有逗号，则只使用第一个值
local function wrapper2()
    return multi(), nil
end
local u, v, w = wrapper2()
assert(u == TODO)
assert(v == TODO)
assert(w == TODO)
