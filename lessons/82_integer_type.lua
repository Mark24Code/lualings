-- Exercise 82: Lua 5.5 — Integer Type
-- Lua 5.5 distinguishes integers and floats with math.type().

-- Integer literals
assert(type(42) == TODO)
assert(math.type(42) == TODO)

-- Float literals
assert(type(42.0) == TODO)
assert(math.type(42.0) == TODO)

-- Hex literals are integers
assert(math.type(0xFF) == TODO)

-- Scientific notation is float
assert(math.type(1e2) == TODO)

-- Division always produces float
assert(math.type(10 / 2) == TODO)

-- Floor division produces integer
assert(math.type(10 // 2) == TODO)

-- tointeger converts to integer if possible
assert(math.tointeger(42.0) == TODO)
assert(math.tointeger(42.5) == TODO)  -- nil if not integer-valued
assert(math.tointeger("42") == TODO)

-- Integer overflow wraps around
assert(math.maxinteger + 1 == TODO)
assert(math.mininteger - 1 == TODO)
