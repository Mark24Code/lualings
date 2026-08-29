-- Exercise 02: nil
-- nil is Lua's way of representing "nothing" or "absence of a value."
-- It is a distinct value — not zero, not false, not empty string.

local a = nil
local b = 0
local c = false
local d = ""

-- TODO: Determine which of these expressions evaluate to true.
-- Hint: nil and false are the only "false" values in Lua.
-- Hint: All other values (including 0 and "") are truthy.

assert((a == nil) == TODO)
assert((b == nil) == TODO)
assert((c == nil) == TODO)
assert((d == nil) == TODO)

-- What happens when you access a table key that doesn't exist?
local t = { foo = 1 }
assert(t.foo == TODO)
assert(t.bar == TODO)
