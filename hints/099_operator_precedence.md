# Hints for Exercise 99: Operator Precedence

## Hint 1

Lua operators have a strict precedence order. Arithmetic (*, /, +, -) binds tighter than comparison (<, >), which binds tighter than logical (and, or).

## Hint 2

Exponentiation (^) is right-associative: 2^3^2 means 2^(3^2), not (2^3)^2.

## Hint 3

Unary operators (-, not, #) bind tighter than binary operators. So -1^2 is -(1^2) = -1, not (-1)^2 = 1.
