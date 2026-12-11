-- Exercise 80: dofile and Dynamic Execution
-- 练习 80：dofile 与动态执行
-- dofile() loads and immediately executes a Lua file.
-- dofile() 加载并立即执行一个 Lua 文件。
-- Unlike require, it doesn't cache the result.
-- 与 require 不同，它不会缓存结果。

-- dofile returns whatever the chunk returns
-- dofile 返回代码块的返回值
-- (We simulate this with load + immediate call here)
-- （这里我们用 load 加立即调用来模拟这一点）
local code = [[
    local x = 10
    local y = 20
    return x + y
]]

local chunk = load(code)
local result = chunk()
assert(result == TODO)

-- Modifying the environment for a chunk
-- 为代码块修改环境
local env = {
    math = math,
    print = print,
    result = 0,
}

local code2 = [[
    result = math.pi * 10
]]

local chunk2, err = load(code2, "dynamic", "t", env)
assert(chunk2 ~= nil)
chunk2()
assert(env.result == TODO)

-- Chunks can access upvalues
-- 代码块可以访问上值
local multiplier = 5
local chunk3 = load("return multiplier * x")
-- This will fail because 'multiplier' is not in the environment
-- 这会失败，因为 'multiplier' 不在环境中
local ok, err3 = pcall(function()
    chunk3()
end)
assert(ok == TODO)
