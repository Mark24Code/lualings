-- Exercise 63: Standard Library — string.format
-- string.format provides printf-style string formatting.

-- %d for integers
assert(string.format("%d", 42) == TODO)
assert(string.format("%05d", 42) == TODO)

-- %f for floats
assert(string.format("%.2f", 3.14159) == TODO)
assert(string.format("%8.2f", 3.14) == TODO)

-- %s for strings
assert(string.format("%10s", "hi") == TODO)
assert(string.format("%-10s", "hi") == TODO)

-- %x for hexadecimal
assert(string.format("%x", 255) == TODO)
assert(string.format("%04X", 42) == TODO)

-- Multiple values
assert(string.format("x=%d, y=%d", 1, 2) == TODO)

-- Escaping % with %%
assert(string.format("100%%") == TODO)

-- Type-specific formatting
assert(string.format("%c", 65) == TODO)   -- character
assert(string.format("%e", 10000) == TODO) -- scientific
