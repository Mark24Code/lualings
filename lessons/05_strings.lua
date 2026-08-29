-- Exercise 05: Strings
-- Strings are immutable sequences of bytes in Lua.
-- They can be delimited by single quotes, double quotes, or long brackets.

local s1 = 'hello'
local s2 = "hello"
local s3 = [[hello]]

-- These all create the same string.
assert(s1 == s2)
assert(s2 == s3)

-- TODO: Predict the values of these expressions.
assert(#s1 == TODO)          -- length of "hello"
assert("hello" .. " world" == TODO)  -- concatenation
assert(string.rep("ha", 3) == TODO)  -- repetition
assert(string.upper("hello") == TODO) -- uppercase
assert(string.sub("hello", 2, 4) == TODO) -- substring

-- Strings are immutable — operations return NEW strings.
local original = "hello"
local modified = string.upper(original)
assert(original == TODO)   -- still lowercase?
assert(modified == TODO)   -- uppercased
