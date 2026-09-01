-- Exercise 89: Weak Tables
-- Weak tables allow the garbage collector to collect entries.
-- The __mode field controls weakness: "k" (keys), "v" (values), "kv" (both).

-- Weak values: values can be collected if no other references exist
local weak_values = {}
setmetatable(weak_values, { __mode = "v" })

local key = {}
weak_values[key] = "value1"

assert(weak_values[key] == TODO)
collectgarbage("collect")
-- Value may or may not be collected (depends on GC timing)

-- Weak keys: keys can be collected
local weak_keys = {}
setmetatable(weak_keys, { __mode = "k" })

do
    local temp_key = "temporary"
    weak_keys[temp_key] = "data"
    assert(weak_keys["temporary"] == TODO)
end
-- temp_key is out of scope, but string keys aren't collected like objects

-- Practical use: cache/cache table
local cache = {}
setmetatable(cache, { __mode = "v" })

local function create_heavy_object()
    return { data = "expensive computation" }
end

local obj = create_heavy_object()
cache[obj] = true
assert(cache[obj] ~= nil)

obj = nil  -- no more references to the object
collectgarbage("collect")
-- The entry in cache will be collected since the value is weak
