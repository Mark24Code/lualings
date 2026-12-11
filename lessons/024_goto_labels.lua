-- Exercise 24: goto and Labels
-- 练习 24：goto 与标签
-- Lua supports goto statements with labels.
-- Lua 支持带标签的 goto 语句。
-- Labels are declared as ::name:: and make control flow explicit.
-- 标签以 ::name:: 声明，使控制流显式化。

-- Basic goto
-- 基本的 goto
local x = 0
::start::
x = x + 1
if x < 5 then
    goto start
end
assert(x == TODO)

-- Labels can be used for early exit from nested blocks
-- 标签可用于从嵌套块中提前退出
local result
do
    for i = 1, 100 do
        if i == 42 then
            result = i
            goto done
        end
    end
    ::done::
end
assert(result == TODO)

-- goto can skip to a later label
-- goto 可以跳到后面的标签
local v = 0
::again::
v = v + 1
if v < 3 then
    goto again
end
::skip::
assert(v == TODO)
