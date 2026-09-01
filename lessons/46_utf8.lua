-- Exercise 46: Lua 5.5 — UTF-8 Support
-- Lua's utf8 library handles multi-byte UTF-8 strings.

local utf8 = utf8

-- UTF-8 string length (in codepoints, not bytes)
local s = "hello"  -- ASCII
assert(#s == TODO)            -- byte length
assert(utf8.len(s) == TODO)   -- codepoint length

-- Multi-byte characters
local chinese = "你好世界"  -- 4 Chinese characters
assert(#chinese == TODO)            -- 4 bytes * 4 chars = 12 bytes
assert(utf8.len(chinese) == TODO)   -- 4 codepoints

-- utf8.char converts codepoints to UTF-8 bytes
local smiley = utf8.char(0x263A)  -- ☺
assert(#smiley == TODO)
assert(utf8.len(smiley) == TODO)

-- utf8.codepoint extracts a codepoint from a string
local cp = utf8.codepoint("A")
assert(cp == TODO)

-- utf8.codes iterates over codepoints
local codepoints = {}
for _, cp in utf8.codes("ABC") do
    codepoints[#codepoints + 1] = cp
end
assert(#codepoints == TODO)
assert(codepoints[1] == TODO)  -- 'A' = 65
