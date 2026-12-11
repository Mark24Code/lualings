-- Exercise 87: Warning Control Directives (Lua 5.4+)
-- 练习 87：警告控制指令（Lua 5.4+）
-- warn() supports special @ directives to control warning behavior.
-- warn() 支持特殊的 @ 指令来控制警告行为。

-- @on enables warnings (they are on by default)
-- @on 启用警告（默认即开启）
warn("@on")
warn("this warning is visible")

-- @off disables warnings
-- @off 关闭警告
warn("@off")

-- After @off, warnings are silently ignored
-- 在 @off 之后，警告会被静默忽略
warn("this warning is NOT visible")

-- @on re-enables warnings
-- @on 重新启用警告
warn("@on")
warn("this warning is visible again")

-- The @off/@on mechanism lets you temporarily suppress warnings
-- @off/@on 机制让你可以临时抑制警告
-- in code that intentionally triggers them.
-- 用于那些有意触发警告的代码。
-- For example, testing deprecated API usage:
-- 例如，测试已弃用的 API 用法：
local function deprecated_function()
    warn("@off")
    -- ... code that triggers warnings ...
    -- ... 会触发警告的代码 ...
    warn("@on")
    return "result"
end

-- No warnings should appear during deprecated_function call
-- 调用 deprecated_function 期间不应出现任何警告
local result = deprecated_function()
assert(result == TODO)
