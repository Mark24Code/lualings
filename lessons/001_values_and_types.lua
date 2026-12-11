-- Exercise 01: Values and Types
-- 练习 01：值与类型
-- Lua is dynamically typed: values have types, not variables.
-- Lua 是动态类型的：值有类型，而变量没有。
-- Use type() to discover a value's type.
-- 使用 type() 可以查询一个值的类型。

local x = 42
local y = "hello"
local z = true
local w = nil

-- TODO: Fill in the correct type strings returned by type()
-- TODO：填入 type() 返回的正确类型字符串
local t1 = type(x) -- What type is 42? / 42 是什么类型？
local t2 = type(y) -- What type is "hello"? / "hello" 是什么类型？
local t3 = type(z) -- What type is true? / true 是什么类型？
local t4 = type(w) -- What type is nil? / nil 是什么类型？
local t5 = type(print) -- What type is print? / print 是什么类型？
local t6 = type({}) -- What type is an empty table? / 空表是什么类型？

assert(t1 == "number")
assert(t2 == "string")
assert(t3 == "boolean")
assert(t4 == "nil")
assert(t5 == "function")
assert(t6 == "table")
