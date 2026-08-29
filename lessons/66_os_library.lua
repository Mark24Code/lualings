-- Exercise 66: Standard Library — os
-- Lua's os library provides operating system facilities.

-- Time functions
assert(type(os.time()) == TODO)
assert(os.time() > TODO)

-- os.clock returns CPU time used by the program
local start = os.clock()
-- do some work
local sum = 0
for i = 1, 1000000 do sum = sum + i end
local elapsed = os.clock() - start
assert(elapsed >= TODO)

-- Date formatting
local date_str = os.date("%Y-%m-%d")
assert(type(date_str) == TODO)
assert(date_str:match("^%d%d%d%d%-%d%d%-%d%d$") ~= nil)

-- os.execute for running shell commands
local exit_type, code = os.execute("true")
assert(exit_type == TODO)
assert(code == TODO)

-- Environment variables
local path = os.getenv("PATH")
assert(type(path) == TODO)

-- Temporary files
local tmp = os.tmpname()
assert(type(tmp) == TODO)
os.remove(tmp)
