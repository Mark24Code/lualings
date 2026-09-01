-- Exercise 99: Operator Precedence
-- Lua has a well-defined operator precedence table.
-- Understanding it prevents subtle bugs.

-- Precedence from LOWEST to HIGHEST:
-- or
-- and
-- <  >  <=  >=  ~=  ==
-- |  (bitwise OR)
-- ~  (bitwise XOR)
-- &  (bitwise AND)
-- <<  >>  (shifts)
-- ..  (concatenation)
-- +  -
-- *  /  //  %
-- not  #  - (unary)  ~ (bitwise NOT)
-- ^  (exponentiation)

-- 'and' binds tighter than 'or'
assert((true or false and false) == TODO)  -- and binds first

-- Comparison binds tighter than logical operators
assert((1 < 2 and 3 > 2) == TODO)

-- Arithmetic binds tighter than comparison
assert((1 + 2 > 2) == TODO)

-- Exponentiation binds tightest of binary operators
assert((2 ^ 3 ^ 2 == 2 ^ 9))  -- right-associative: 2^(3^2) = 2^9 = 512

-- Unary operators bind tighter than binary
assert((-1 ^ 2 == TODO))  -- -(1^2) = -1, not (-1)^2 = 1

-- Concatenation binds tighter than 'or'/'and' but weaker than arithmetic
assert(("a" .. "b" == TODO))

-- .. is right-associative
assert(("a" .. "b" .. "c" == TODO))  -- left to right is fine

-- Careful with mixed operators
local x = 5
-- Is this (x + 3) * 2 or x + (3 * 2)?
assert((x + 3 * 2 == TODO))  -- multiplication first: x + 6

-- Parentheses override precedence
assert(((x + 3) * 2 == TODO))  -- now it's 16
