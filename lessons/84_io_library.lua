-- Exercise 84: Standard Library — io
-- Lua's io library provides file I/O operations.

-- Writing and reading a temporary file
local filename = os.tmpname()
local f = io.open(filename, "w")
assert(f ~= nil)

f:write("hello world\n")
f:write("second line\n")
f:close()

-- Reading the file
local f2 = io.open(filename, "r")
assert(f2 ~= nil)

local content = f2:read("*a")  -- read all
assert(content:find("hello world") ~= nil)
assert(content:find("second line") ~= nil)

-- Reading line by line
f2:seek("set", 0)  -- rewind to start
local line1 = f2:read("*l")
local line2 = f2:read("*l")
assert(line1 == TODO)
assert(line2 == TODO)

f2:close()
os.remove(filename)

-- io.write writes to stdout
io.write("This goes to stdout\n")

-- io.open modes
local modes = {"r", "w", "a", "r+", "w+", "a+"}
assert(#modes == TODO)
