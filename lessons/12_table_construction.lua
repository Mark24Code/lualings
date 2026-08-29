-- Exercise 12: Table Construction
-- Tables are Lua's only data structure.
-- They can be created using curly braces.

-- Empty table
local empty = {}
assert(type(empty) == TODO)

-- Array-style (integer-indexed)
local arr = {10, 20, 30}
assert(arr[1] == TODO)
assert(arr[2] == TODO)
assert(arr[3] == TODO)

-- Dictionary-style (string-keyed)
local dict = {name = "Lua", version = 5.5}
assert(dict.name == TODO)
assert(dict["version"] == TODO)

-- Mixed table
local mixed = {1, 2, name = "test", [true] = "yes"}
assert(mixed[1] == TODO)
assert(mixed.name == TODO)
assert(mixed[true] == TODO)

-- Computed keys
local key = "score"
local t = {[key] = 100}
assert(t.score == TODO)

-- Long table constructor (trailing comma is allowed)
local colors = {
    "red",
    "green",
    "blue",
}
assert(#colors == TODO)
