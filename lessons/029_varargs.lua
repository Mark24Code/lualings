-- Exercise 29: Varargs and select
-- 练习 29：可变参数与 select
-- Lua functions can accept variable numbers of arguments using '...'
-- Lua 函数可以使用 '...' 接受可变数量的实参

local function varargs(...)
    local args = {...}
    return #args
end

assert(varargs() == TODO)
assert(varargs(1) == TODO)
assert(varargs(1, 2, 3) == TODO)

-- select('#', ...) returns the number of arguments
-- select('#', ...) 返回实参的数量
local function count(...)
    return select('#', ...)
end

assert(count(1, 2, 3) == TODO)
assert(count() == TODO)

-- select(n, ...) returns arguments starting from position n
-- select(n, ...) 返回从位置 n 开始的实参
local function first_two(...)
    return select(1, ...)
end
local function second(...)
    return select(2, ...)
end

assert(first_two(10, 20, 30) == TODO)
assert(second(10, 20, 30) == TODO)

-- The '...' collects all arguments into a table (using table.pack or {...})
-- '...' 会将所有实参收集到一个表中（使用 table.pack 或 {...}）
local function pack(...)
    return select('#', ...), ...
end

local n, v1, v2 = pack("a", "b")
assert(n == TODO)
assert(v1 == TODO)
assert(v2 == TODO)
