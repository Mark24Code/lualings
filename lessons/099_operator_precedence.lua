-- Exercise 99: Operator Precedence
-- 练习 99：运算符优先级
-- Lua has a well-defined operator precedence table.
-- Lua 有一套定义明确的运算符优先级表。
-- Understanding it prevents subtle bugs.
-- 理解它可以避免微妙的错误。

-- Precedence from LOWEST to HIGHEST:
-- 优先级从低到高：
-- or
-- or（或）
-- and
-- and（与）
-- <  >  <=  >=  ~=  ==
-- <  >  <=  >=  ~=  ==（比较运算符）
-- |  (bitwise OR)
-- |（按位或）
-- ~  (bitwise XOR)
-- ~（按位异或）
-- &  (bitwise AND)
-- &（按位与）
-- <<  >>  (shifts)
-- <<  >>（移位）
-- ..  (concatenation)
-- ..（拼接）
-- +  -
-- +  -（加减）
-- *  /  //  %
-- *  /  //  %（乘、除、整除、取模）
-- not  #  - (unary)  ~ (bitwise NOT)
-- not  #  -（一元）  ~（按位取反）
-- ^  (exponentiation)
-- ^（幂运算）

-- 'and' binds tighter than 'or'
-- 'and' 的结合比 'or' 更紧
assert((true or false and false) == TODO)  -- and binds first / and 先结合

-- Comparison binds tighter than logical operators
-- 比较运算符的结合比逻辑运算符更紧
assert((1 < 2 and 3 > 2) == TODO)

-- Arithmetic binds tighter than comparison
-- 算术运算符的结合比比较运算符更紧
assert((1 + 2 > 2) == TODO)

-- Exponentiation binds tightest of binary operators
-- 幂运算符在二元运算符中结合最紧
assert((2 ^ 3 ^ 2 == 2 ^ 9))  -- right-associative: 2^(3^2) = 2^9 = 512 / 右结合：2^(3^2) = 2^9 = 512

-- Unary operators bind tighter than binary
-- 一元运算符的结合比二元运算符更紧
assert((-1 ^ 2 == TODO))  -- -(1^2) = -1, not (-1)^2 = 1 / -(1^2) = -1，而不是 (-1)^2 = 1

-- Concatenation binds tighter than 'or'/'and' but weaker than arithmetic
-- 拼接的结合比 'or'/'and' 更紧，但比算术运算符更松
assert(("a" .. "b" == TODO))

-- .. is right-associative
-- .. 是右结合的
assert(("a" .. "b" .. "c" == TODO))  -- left to right is fine / 从左到右也没问题

-- Careful with mixed operators
-- 小心混合运算符
local x = 5
-- Is this (x + 3) * 2 or x + (3 * 2)?
-- 这是 (x + 3) * 2 还是 x + (3 * 2)？
assert((x + 3 * 2 == TODO))  -- multiplication first: x + 6 / 先乘：x + 6

-- Parentheses override precedence
-- 括号会覆盖优先级
assert(((x + 3) * 2 == TODO))  -- now it's 16 / 现在是 16
