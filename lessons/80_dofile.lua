-- Exercise 80: dofile and Dynamic Execution
-- dofile() loads and immediately executes a Lua file.
-- Unlike require, it doesn't cache the result.

-- dofile returns whatever the chunk returns
-- (We simulate this with load + immediate call here)
local code = [[
    local x = 10
    local y = 20
    return x + y
]]

local chunk = load(code)
local result = chunk()
assert(result == TODO)

-- Modifying the environment for a chunk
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
local multiplier = 5
local chunk3 = load("return multiplier * x")
-- This will fail because 'multiplier' is not in the environment
local ok, err3 = pcall(function()
    chunk3()
end)
assert(ok == TODO)
