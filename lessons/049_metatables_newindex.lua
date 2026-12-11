-- Exercise 49: __newindex Metamethod
-- 练习 49：__newindex 元方法
-- __newindex is called when you assign to a key that doesn't exist.
-- 当你给一个不存在的键赋值时会调用 __newindex。

local storage = {}
local mt = {
    __newindex = function(t, key, value)
        rawset(storage, key, value)
    end
}

local t = {}
setmetatable(t, mt)

-- This triggers __newindex
-- 这会触发 __newindex
t.name = "Alice"
t.age = 30

-- The values go to storage, not to t directly
-- 这些值进入 storage，而不是直接进入 t
assert(rawget(t, "name") == TODO)
assert(storage.name == TODO)
assert(storage.age == TODO)

-- But once set via rawset, direct access works without __newindex
-- 但一旦通过 rawset 设置，直接访问就无需 __newindex
rawset(t, "direct", "value")
assert(t.direct == TODO)

-- __newindex is NOT called for existing keys
-- 对于已存在的键，不会调用 __newindex
local count = 0
local t2 = setmetatable({ existing = 1 }, {
    __newindex = function(_, _, _)
        count = count + 1
    end
})
t2.existing = 2   -- no __newindex (key exists) / 不调用 __newindex（键已存在）
t2.new_key = 3    -- __newindex fires / 触发 __newindex
assert(count == TODO)
