-- Exercise 79: load and loadfile
-- load() compiles a string into a function.
-- loadfile() compiles a file into a function.

-- Basic load
local f, err = load("return 42")
assert(f ~= nil)
assert(f() == TODO)

-- load with errors
local f2, err2 = load("invalid syntax !!!")
assert(f2 == TODO)  -- nil on syntax error
assert(type(err2) == TODO)

-- load with an environment
local env = { x = 100 }
local g = load("return x", nil, "t", env)
assert(g ~= nil)
assert(g() == TODO)

-- load with restricted environment
local restricted = {}
local h, err3 = load("return print('hi')", nil, "t", restricted)
assert(h ~= nil)  -- load succeeds: 'print' is syntactically valid

-- But calling the function fails: 'print' is not in restricted env
local ok, runtime_err = pcall(h)
assert(ok == TODO)  -- runtime error: global 'print' not found

-- Dynamically generated code
local code_parts = {"return "}
for i = 1, 5 do
    code_parts[#code_parts + 1] = tostring(i)
    if i < 5 then
        code_parts[#code_parts + 1] = " + "
    end
end
local chunk = load(table.concat(code_parts))
assert(chunk ~= nil)
assert(chunk() == TODO)  -- 1+2+3+4+5 = 15
