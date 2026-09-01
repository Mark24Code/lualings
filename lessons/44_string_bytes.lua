-- Exercise 44: Lua 5.5 — String Byte Operations
-- Strings can be manipulated at the byte level.

local s = "Hello, Lua!"

-- string.byte returns the byte values
assert(string.byte(s, 1) == TODO)    -- 'H' = 72
assert(string.byte(s, -1) == TODO)   -- '!' = 33

-- Multiple bytes at once
local b1, b2, b3 = string.byte(s, 1, 3)
assert(b1 == TODO)   -- 'H'
assert(b2 == TODO)   -- 'e'
assert(b3 == TODO)   -- 'l'

-- string.char creates strings from byte values
assert(string.char(72) == TODO)    -- 'H'
assert(string.char(72, 101, 108) == TODO)  -- 'Hel'

-- Building a string from bytes
local bytes = {72, 101, 108, 108, 111}
local chars = {}
for _, b in ipairs(bytes) do
    chars[#chars + 1] = string.char(b)
end
assert(table.concat(chars) == TODO)

-- XOR encryption example
local function encrypt(s, key)
    local result = {}
    for i = 1, #s do
        local byte = string.byte(s, i)
        result[#result + 1] = string.char(byte ~ key)
    end
    return table.concat(result)
end

local encrypted = encrypt("hello", 42)
local decrypted = encrypt(encrypted, 42)
assert(decrypted == TODO)
