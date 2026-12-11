-- Exercise 84: Standard Library — io
-- 练习 84：标准库 — io
-- Lua's io library provides file I/O operations.
-- Lua 的 io 库提供文件 I/O 操作。

-- Writing and reading a temporary file
-- 写入并读取一个临时文件
local filename = os.tmpname()
local f = io.open(filename, "w")
assert(f ~= nil)

f:write("hello world\n")
f:write("second line\n")
f:close()

-- Reading the file
-- 读取文件
local f2 = io.open(filename, "r")
assert(f2 ~= nil)

local content = f2:read("*a")  -- read all / 读取全部内容
assert(content:find("hello world") ~= nil)
assert(content:find("second line") ~= nil)

-- Reading line by line
-- 逐行读取
f2:seek("set", 0)  -- rewind to start / 回到文件开头
local line1 = f2:read("*l")
local line2 = f2:read("*l")
assert(line1 == TODO)
assert(line2 == TODO)

f2:close()
os.remove(filename)

-- io.write writes to stdout
-- io.write 写入标准输出
io.write("This goes to stdout\n")

-- io.open modes
-- io.open 的模式
local modes = {"r", "w", "a", "r+", "w+", "a+"}
assert(#modes == TODO)
