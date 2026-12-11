-- Exercise 39: Lua 5.5 — String Pattern Quantifiers
-- 练习 39：Lua 5.5 — 字符串模式量词
-- Lua patterns use +, -, *, ? as quantifiers (not * or + like regex).
-- Lua 模式使用 +、-、*、? 作为量词（不像正则那样用 * 或 +）。

local s = "abc abc abc"

-- + means one or more (greedy)
-- + 表示一个或多个（贪婪）
local match = string.match(s, "%a+")
assert(match == TODO)

-- - means zero or more (lazy/non-greedy)
-- - 表示零个或多个（懒惰/非贪婪）
local match2 = string.match(s, "%a-")
assert(match2 == TODO)

-- * means zero or more (greedy) — same as - but different semantics
-- * 表示零个或多个（贪婪）——与 - 相同但语义不同
local match3 = string.match(s, "%a*")
assert(match3 == TODO)

-- ? means zero or one (optional)
-- ? 表示零个或一个（可选）
local match4 = string.match("abc", "%a?%a?")
assert(match4 == TODO)

-- Captures with quantifiers
-- 带量词的捕获
local year, month, day = string.match("2024-01-15", "(%d+)-(%d+)-(%d+)")
assert(year == TODO)
assert(month == TODO)
assert(day == TODO)

-- Lazy quantifier with captures
-- 带捕获的懒惰量词
local first_word = string.match("hello world foo", "(.-)%s")
assert(first_word == TODO)

-- Greedy quantifier with captures
-- 带捕获的贪婪量词
local last_word = string.match("hello world foo", "(%S+)%s*$")
assert(last_word == TODO)
