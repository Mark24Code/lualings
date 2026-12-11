-- Exercise 100: Lua 5.5 — Comprehensive Integration
-- 练习 100：Lua 5.5 —— 综合集成
-- This exercise combines multiple Lua concepts.
-- 本练习综合了多个 Lua 概念。

-- 1. Closures and upvalues
-- 1. 闭包与上值
local function create_accumulator(initial)
    local value = initial
    return {
        get = function() return value end,
        add = function(n) value = value + n end,
        reset = function() value = initial end,
    }
end

local acc = create_accumulator(0)
acc.add(10)
acc.add(5)
assert(acc.get() == TODO)
acc.reset()
assert(acc.get() == TODO)

-- 2. Metatables and OOP
-- 2. 元表与面向对象
local Counter = {}
Counter.__index = Counter

function Counter.new(start)
    return setmetatable({ value = start or 0 }, Counter)
end

function Counter:increment(n)
    self.value = self.value + (n or 1)
    return self
end

function Counter:__tostring()
    return "Counter(" .. self.value .. ")"
end

local c = Counter.new(0)
c:increment():increment():increment(5)
assert(c.value == TODO)
assert(tostring(c) == TODO)

-- 3. Coroutines as generators
-- 3. 以协程作为生成器
local function fibonacci()
    local a, b = 0, 1
    return coroutine.wrap(function()
        while true do
            coroutine.yield(a)
            a, b = b, a + b
        end
    end)
end

local fibs = {}
for v in fibonacci() do
    fibs[#fibs + 1] = v
    if #fibs >= 8 then break end
end
assert(fibs[1] == TODO)
assert(fibs[8] == TODO)

-- 4. Dynamic code generation
-- 4. 动态代码生成
local function make_operation(op)
    local code = string.format("return function(a, b) return a %s b end", op)
    local f = load(code)()
    return f
end

local add = make_operation("+")
local mul = make_operation("*")
assert(add(2, 3) == TODO)
assert(mul(4, 5) == TODO)

-- 5. Pattern matching for data extraction
-- 5. 用模式匹配提取数据
local data = "Name: Alice, Age: 30, City: NYC"
local name, age, city = string.match(data, "Name: (%a+), Age: (%d+), City: (%a+)")
assert(name == TODO)
assert(age == TODO)
assert(city == TODO)

print("Exercise 100: Integration test passed!")
