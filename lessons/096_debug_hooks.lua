-- Exercise 96: Lua 5.5 — Debug Library — Hooks
-- 练习 96：Lua 5.5 —— 调试库 —— 钩子
-- debug.sethook sets hooks that are called during execution.
-- debug.sethook 设置在执行期间被调用的钩子。

local call_count = 0
local line_count = 0

debug.sethook(function(event)
    if event == "call" then
        call_count = call_count + 1
    elseif event == "line" then
        line_count = line_count + 1
    end
end, "cl")  -- call and line events / 调用和行事件

-- A function that generates some events
-- 一个会生成一些事件的函数
local function sample()
    local x = 1
    local y = 2
    return x + y
end

local result = sample()
debug.sethook()  -- clear hooks / 清除钩子

assert(result == TODO)
assert(call_count >= TODO)
assert(line_count >= TODO)

-- Return hook
-- 返回钩子
local returns = 0
debug.sethook(function(event)
    if event == "return" then
        returns = returns + 1
    end
end, "r")

sample()
debug.sethook()

assert(returns >= TODO)
