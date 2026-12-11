-- Exercise 02: nil
-- 练习 02：nil
-- nil is Lua's way of representing "nothing" or "absence of a value."
-- nil 是 Lua 表示“空”或“值不存在”的方式。
-- It is a distinct value — not zero, not false, not empty string.
-- 它是一个独立的值——不是 0，不是 false，也不是空字符串。

local a = nil
local b = 0
local c = false
local d = ""

-- TODO: Determine which of these expressions evaluate to true.
-- TODO：判断下列哪些表达式求值为 true。
-- Hint: nil and false are the only "false" values in Lua.
-- 提示：nil 和 false 是 Lua 中仅有的“假”值。
-- Hint: All other values (including 0 and "") are truthy.
-- 提示：所有其他值（包括 0 和 ""）都是真值。

assert((a == nil) == TODO)
assert((b == nil) == TODO)
assert((c == nil) == TODO)
assert((d == nil) == TODO)

-- What happens when you access a table key that doesn't exist?
-- 访问表中不存在的键时会发生什么？
local t = { foo = 1 }
assert(t.foo == TODO)
assert(t.bar == TODO)
