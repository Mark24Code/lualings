-- Exercise 46: Lua 5.5 — UTF-8 Support
-- 练习 46：Lua 5.5 — UTF-8 支持
-- Lua's utf8 library handles multi-byte UTF-8 strings.
-- Lua 的 utf8 库处理多字节 UTF-8 字符串。

local utf8 = utf8

-- UTF-8 string length (in codepoints, not bytes)
-- UTF-8 字符串长度（以码点计，而非字节）
local s = "hello"  -- ASCII / ASCII 字符串
assert(#s == TODO)            -- byte length / 字节长度
assert(utf8.len(s) == TODO)   -- codepoint length / 码点长度

-- Multi-byte characters
-- 多字节字符
local chinese = "你好世界"  -- 4 Chinese characters / 4 个汉字
assert(#chinese == TODO)            -- 4 bytes * 4 chars = 12 bytes / 4 字节 * 4 个字符 = 12 字节
assert(utf8.len(chinese) == TODO)   -- 4 codepoints / 4 个码点

-- utf8.char converts codepoints to UTF-8 bytes
-- utf8.char 将码点转换为 UTF-8 字节
local smiley = utf8.char(0x263A)  -- ☺ / 笑脸符号 ☺
assert(#smiley == TODO)
assert(utf8.len(smiley) == TODO)

-- utf8.codepoint extracts a codepoint from a string
-- utf8.codepoint 从字符串中提取一个码点
local cp = utf8.codepoint("A")
assert(cp == TODO)

-- utf8.codes iterates over codepoints
-- utf8.codes 遍历码点
local codepoints = {}
for _, cp in utf8.codes("ABC") do
    codepoints[#codepoints + 1] = cp
end
assert(#codepoints == TODO)
assert(codepoints[1] == TODO)  -- 'A' = 65 / 字符 'A' 的码点为 65
