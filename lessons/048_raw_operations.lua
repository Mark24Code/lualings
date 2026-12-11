-- Exercise 48: rawget, rawset, rawequal, rawlen
-- 练习 48：rawget、rawset、rawequal、rawlen
-- These functions bypass metamethods for direct table access.
-- 这些函数绕过元方法，直接访问表。

local t = {}
setmetatable(t, {
    __index = function(_, key)
        return "meta:" .. key
    end,
    __newindex = function(_, key, value)
        error("Cannot set " .. key)
    end,
    __len = function()
        return 42
    end
})

-- rawget bypasses __index
-- rawget 绕过 __index
assert(rawget(t, "anything") == TODO)
assert(t.anything == TODO)  -- triggers __index / 触发 __index

-- rawset bypasses __newindex
-- rawset 绕过 __newindex
rawset(t, "x", 10)
assert(t.x == TODO)  -- rawget returns 10 / rawget 返回 10
assert(rawget(t, "x") == TODO)

-- rawequal tests identity without metamethods
-- rawequal 在不用元方法的情况下测试同一性
local a = {1, 2, 3}
local b = {1, 2, 3}
assert((a == b) == TODO)       -- might use __eq / 可能使用 __eq
assert(rawequal(a, b) == TODO) -- always checks identity / 始终检查同一性

-- rawlen bypasses __len
-- rawlen 绕过 __len
local arr = {1, 2, 3}
assert(rawlen(arr) == TODO)
assert(#arr == TODO)
