-- Exercise 09: Integer Conversions and Overflow
-- Lua 5.5 provides math.tointeger() for explicit integer conversion
-- and has well-defined integer overflow behavior.

-- math.tointeger converts a value to an integer if possible
assert(math.tointeger(42.0) == TODO)     -- float with integer value
assert(math.tointeger(42.5) == TODO)     -- nil: not integer-valued
assert(math.tointeger("42") == TODO)     -- string that looks like integer
assert(math.tointeger("3.14") == TODO)   -- nil: not integer-valued

-- Integer overflow wraps around (two's complement)
assert(math.maxinteger + 1 == TODO)      -- wraps to mininteger
assert(math.mininteger - 1 == TODO)      -- wraps to maxinteger

-- Integer vs float arithmetic precision
local int_result = 1 + 2  -- integer arithmetic
local float_result = 1.0 + 2.0  -- float arithmetic
assert(type(int_result) == TODO)
assert(type(float_result) == TODO)

-- Large integers maintain precision
local big = 2^53  -- exact in 64-bit integer
assert(big == TODO)
assert(big + 1 == big)  -- lost precision!
