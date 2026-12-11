-- Exercise 89: Weak Tables
-- 练习 89：弱表
-- Weak tables allow the garbage collector to collect entries.
-- 弱表允许垃圾回收器回收其中的条目。
-- The __mode field controls weakness: "k" (keys), "v" (values), "kv" (both).
-- __mode 字段控制弱化方式："k"（键）、"v"（值）、"kv"（两者）。

-- Weak values: values can be collected if no other references exist
-- 弱值：如果不存在其他引用，值就可以被回收
local weak_values = {}
setmetatable(weak_values, { __mode = "v" })

local key = {}
weak_values[key] = "value1"

assert(weak_values[key] == TODO)
collectgarbage("collect")
-- Value may or may not be collected (depends on GC timing)
-- 该值可能被回收，也可能不会被回收（取决于垃圾回收的时机）

-- Weak keys: keys can be collected
-- 弱键：键可以被回收
local weak_keys = {}
setmetatable(weak_keys, { __mode = "k" })

do
    local temp_key = "temporary"
    weak_keys[temp_key] = "data"
    assert(weak_keys["temporary"] == TODO)
end
-- temp_key is out of scope, but string keys aren't collected like objects
-- temp_key 已离开作用域，但字符串键不会像对象那样被回收

-- Practical use: cache/cache table
-- 实际用途：缓存/缓存表
local cache = {}
setmetatable(cache, { __mode = "v" })

local function create_heavy_object()
    return { data = "expensive computation" }
end

local obj = create_heavy_object()
cache[obj] = true
assert(cache[obj] ~= nil)

obj = nil  -- no more references to the object / 该对象已无更多引用
collectgarbage("collect")
-- The entry in cache will be collected since the value is weak
-- 由于值是弱引用，cache 中的该条目将被回收
