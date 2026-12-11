-- Exercise 44: Lua 5.5 — String Byte Operations
-- 练习 44：Lua 5.5 — 字符串字节操作
-- Strings can be manipulated at the byte level.
-- 字符串可以在字节层面进行操作。

local s = "Hello, Lua!"

-- string.byte returns the byte values
-- string.byte 返回字节值
assert(string.byte(s, 1) == TODO)    -- 'H' = 72 / 字符 'H' 的字节值为 72
assert(string.byte(s, -1) == TODO)   -- '!' = 33 / 字符 '!' 的字节值为 33

-- Multiple bytes at once
-- 一次获取多个字节
local b1, b2, b3 = string.byte(s, 1, 3)
assert(b1 == TODO)   -- 'H' / 字符 'H'
assert(b2 == TODO)   -- 'e' / 字符 'e'
assert(b3 == TODO)   -- 'l' / 字符 'l'

-- string.char creates strings from byte values
-- string.char 根据字节值创建字符串
assert(string.char(72) == TODO)    -- 'H' / 字符 'H'
assert(string.char(72, 101, 108) == TODO)  -- 'Hel' / 字符串 'Hel'

-- Building a string from bytes
-- 从字节构建字符串
local bytes = {72, 101, 108, 108, 111}
local chars = {}
for _, b in ipairs(bytes) do
    chars[#chars + 1] = string.char(b)
end
assert(table.concat(chars) == TODO)

-- XOR encryption example
-- XOR 加密示例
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
