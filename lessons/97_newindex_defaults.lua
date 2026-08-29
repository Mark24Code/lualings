-- Exercise 97: Lua 5.5 — __newindex with Default Values
-- Using __newindex to provide default values for table fields.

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
            rawset(_, key, value)
        end
    })
end

local obj = make_with_defaults({ name = "widget" })

-- Default values work through __index
assert(obj.color == TODO)
assert(obj.size == TODO)
assert(obj.visible == TODO)
assert(obj.name == TODO)

-- Setting a value uses __newindex
obj.color = "blue"
assert(obj.color == TODO)

-- The object table itself has the set value
assert(rawget(obj, "color") == TODO)

-- Unknown keys fall through to defaults
assert(obj.missing_key == nil)  -- not in defaults either
