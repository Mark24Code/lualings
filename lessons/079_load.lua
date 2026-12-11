-- Exercise 79: load and loadfile
-- 练习 79：load 与 loadfile
-- load() compiles a string into a function.
-- load() 将字符串编译为函数。
-- loadfile() compiles a file into a function.
-- loadfile() 将文件编译为函数。

-- Basic load
-- 基本的 load
local f, err = load("return 42")
assert(f ~= nil)
assert(f() == TODO)

-- load with errors
-- 带错误的 load
local f2, err2 = load("invalid syntax !!!")
assert(f2 == TODO)  -- nil on syntax error / 语法错误时返回 nil
assert(type(err2) == TODO)

-- load with an environment
-- 带环境的 load
local env = { x = 100 }
local g = load("return x", nil, "t", env)
assert(g ~= nil)
assert(g() == TODO)

-- load with restricted environment
-- 带受限环境的 load
local restricted = {}
local h, err3 = load("return print('hi')", nil, "t", restricted)
assert(h ~= nil)  -- load succeeds: 'print' is syntactically valid / load 成功：'print' 在语法上是合法的

-- But calling the function fails: 'print' is not in restricted env
-- 但调用该函数会失败：'print' 不在受限环境中
local ok, runtime_err = pcall(h)
assert(ok == TODO)  -- runtime error: global 'print' not found / 运行时错误：找不到全局 'print'

-- Dynamically generated code
-- 动态生成的代码
local code_parts = {"return "}
for i = 1, 5 do
    code_parts[#code_parts + 1] = tostring(i)
    if i < 5 then
        code_parts[#code_parts + 1] = " + "
    end
end
local chunk = load(table.concat(code_parts))
assert(chunk ~= nil)
assert(chunk() == TODO)  -- 1+2+3+4+5 = 15 / 即 1+2+3+4+5 等于 15
