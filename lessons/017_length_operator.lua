-- Exercise 17: The Length Operator
-- The # operator returns the "length" of a table or string.
-- For tables, it returns the length of the sequence part.

-- Strings: straightforward byte count
assert(#"hello" == TODO)
assert(#"" == TODO)

-- Tables: #t returns the boundary index
local arr = {10, 20, 30, 40, 50}
assert(#arr == TODO)

-- A table with a hole (nil gap) has undefined behavior for #
local sparse = {1, 2, nil, 4, 5}
-- The length operator may return 2 or 5 — it's undefined!
-- Avoid relying on # for sparse tables.

-- Non-sequence tables: # is unreliable
local dict = {a = 1, b = 2, c = 3}
assert(#dict == TODO)  -- 0 (no integer sequence starting at 1)

-- A table with only string keys
local named = {foo = "bar"}
assert(#named == TODO)  -- 0
