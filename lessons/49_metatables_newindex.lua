-- Exercise 49: __newindex Metamethod
-- __newindex is called when you assign to a key that doesn't exist.

local storage = {}
local mt = {
    __newindex = function(t, key, value)
        rawset(storage, key, value)
    end
}

local t = {}
setmetatable(t, mt)

-- This triggers __newindex
t.name = "Alice"
t.age = 30

-- The values go to storage, not to t directly
assert(rawget(t, "name") == TODO)
assert(storage.name == TODO)
assert(storage.age == TODO)

-- But once set via rawset, direct access works without __newindex
rawset(t, "direct", "value")
assert(t.direct == TODO)

-- __newindex is NOT called for existing keys
local count = 0
local t2 = setmetatable({ existing = 1 }, {
    __newindex = function(_, _, _)
        count = count + 1
    end
})
t2.existing = 2   -- no __newindex (key exists)
t2.new_key = 3    -- __newindex fires
assert(count == TODO)
