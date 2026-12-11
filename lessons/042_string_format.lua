-- Exercise 42: Standard Library — string.format
-- 练习 42：标准库 — string.format
-- string.format provides printf-style string formatting.
-- string.format 提供 printf 风格的字符串格式化。

-- %d for integers
-- %d 用于整数
assert(string.format("%d", 42) == TODO)
assert(string.format("%05d", 42) == TODO)

-- %f for floats
-- %f 用于浮点数
assert(string.format("%.2f", 3.14159) == TODO)
assert(string.format("%8.2f", 3.14) == TODO)

-- %s for strings
-- %s 用于字符串
assert(string.format("%10s", "hi") == TODO)
assert(string.format("%-10s", "hi") == TODO)

-- %x for hexadecimal
-- %x 用于十六进制
assert(string.format("%x", 255) == TODO)
assert(string.format("%04X", 42) == TODO)

-- Multiple values
-- 多个值
assert(string.format("x=%d, y=%d", 1, 2) == TODO)

-- Escaping % with %%
-- 使用 %% 转义 %
assert(string.format("100%%") == TODO)

-- Type-specific formatting
-- 类型专属格式化
assert(string.format("%c", 65) == TODO)   -- character / 字符
assert(string.format("%e", 10000) == TODO) -- scientific / 科学计数法
