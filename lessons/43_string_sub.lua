-- Exercise 43: Lua 5.5 — string.sub Patterns
-- Advanced substring operations with string.sub.

local s = "Hello, World!"

-- Negative indices count from the end
assert(string.sub(s, -6) == TODO)      -- "World!"
assert(string.sub(s, 1, -8) == TODO)   -- "Hello,"

-- Extracting file extension
local filename = "document.lua"
local dot_pos = string.find(filename, "%.")
assert(dot_pos == TODO)
assert(string.sub(filename, dot_pos + 1) == TODO)

-- Trimming whitespace
local function trim(str)
    return str:match("^%s*(.-)%s*$")
end
assert(trim("  hello  ") == TODO)
assert(trim("no spaces") == TODO)

-- Building a string from parts using table.concat
local parts = {}
for i = 1, 5 do
    parts[i] = string.format("%02d", i)
end
assert(table.concat(parts, ":") == TODO)
