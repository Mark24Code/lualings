-- Exercise 66: error and assert
-- 练习 66：error 与 assert
-- error() raises an error (never returns normally).
-- error() 抛出一个错误（从不正常返回）。
-- assert() raises an error if its first argument is false/nil.
-- 如果 assert() 的第一个参数为假值或 nil，它会抛出一个错误。

-- assert with a true condition does nothing
-- 条件为真时 assert 什么也不做
assert(1 == 1)
assert(true)

-- assert with a false/nil condition raises an error
-- 条件为假值或 nil 时 assert 抛出错误
local ok, err = pcall(function()
    assert(false, "something went wrong")
end)
assert(ok == TODO)
assert(err:find("something went wrong") ~= nil)

-- error() with a message
-- 带消息的 error()
local ok2, err2 = pcall(function()
    error("fatal error")
end)
assert(ok2 == TODO)
assert(type(err2) == TODO)

-- error with a level argument controls the error location
-- 带 level 参数的 error 控制错误位置
-- level 1 (default) points to the error() call
-- level 1（默认）指向 error() 调用处
-- level 2 points to the function calling error()
-- level 2 指向调用 error() 的函数
-- level 0 suppresses the location info
-- level 0 抑制位置信息
local ok3, err3 = pcall(function()
    error("no location", 0)
end)
assert(ok3 == TODO)
assert(not err3:match(":%d+:"))  -- no file:line info / 没有文件:行号信息
