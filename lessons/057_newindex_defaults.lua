-- Exercise 57: Lua 5.5 — __newindex with Default Values
-- 练习 57：Lua 5.5 —— 带默认值的 __newindex
-- Using __newindex to provide default values for table fields.
-- 使用 __newindex 为表字段提供默认值。

local defaults = {
    color = "red",
    size = 10,
    visible = true,
}

local function make_with_defaults(t)
    return setmetatable(t, {
        __index = defaults,
        __newindex = function(_, key, value)
            -- Store non-default values normally
            -- 正常存储非默认值
            rawset(_, key, value)
        end
    })
end

local obj = make_with_defaults({ name = "widget" })

-- Default values work through __index
-- 默认值通过 __index 生效
assert(obj.color == TODO)
assert(obj.size == TODO)
assert(obj.visible == TODO)
assert(obj.name == TODO)

-- Setting a value uses __newindex
-- 设置值会用到 __newindex
obj.color = "blue"
assert(obj.color == TODO)

-- The object table itself has the set value
-- 对象表本身持有所设置的值
assert(rawget(obj, "color") == TODO)

-- Unknown keys fall through to defaults
-- 未知的键会落到默认值上
assert(obj.missing_key == nil)  -- not in defaults either / 默认值中也没有
