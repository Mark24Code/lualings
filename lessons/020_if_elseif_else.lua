-- Exercise 20: if/elseif/else
-- 练习 20：if/elseif/else
-- Lua's conditional structure uses if...then...elseif...else...end.
-- Lua 的条件结构使用 if...then...elseif...else...end。
-- Any value that is not nil or false is considered true.
-- 任何不是 nil 或 false 的值都被视为真。

local x = 10

-- Basic if
-- 基本的 if
if x > 5 then
    x = x * 2
end
assert(x == 20)

-- if/else
-- if/else 分支
local y = 3
if y > 5 then
    y = "big"
else
    y = "small"
end
assert(y == "small")

-- if/elseif/else chain
-- if/elseif/else 链
local z = 15
local label
if z < 10 then
    label = "low"
elseif z < 20 then
    label = "medium"
else
    label = "high"
end
assert(label == "medium")

-- Truthiness: 0 and "" are true!
-- 真值性：0 和 "" 都是真！
if 0 then
    assert(true)
end
if "" then
    assert(true)
end
