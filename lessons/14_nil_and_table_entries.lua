-- Exercise 14: Nil and Table Entries
-- Accessing a missing key returns nil.
-- Setting a key to nil removes it from the table.

local t = {a = 1, b = 2, c = 3}

-- Accessing missing keys
assert(t.a == TODO)
assert(t.d == TODO)

-- Removing an entry by setting to nil
t.b = nil
assert(t.b == TODO)

-- The 'next' function skips nil values
local count = 0
for k, v in pairs(t) do
    count = count + 1
end
assert(count == TODO)

-- Adding new entries dynamically
t.new_key = "new value"
assert(t.new_key == TODO)
assert(t["new_key"] == TODO)

-- The 'in' operator checks for nil
assert((t.a ~= nil) == TODO)
assert((t.d ~= nil) == TODO)
