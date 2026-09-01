# Explanation for Exercise 99: Operator Precedence

Lua's operator precedence from lowest to highest:
1. `or`
2. `and`
3. Relational: `<`, `>`, `<=`, `>=`, `~=`, `==`
4. Bitwise: `|`, `~`, `&`, `<<`, `>>`
5. Concatenation: `..`
6. Arithmetic: `+`, `-`
7. Multiplicative: `*`, `/`, `//`, `%`
8. Unary: `not`, `#`, `-`, `~` (bitwise NOT)
9. Exponentiation: `^`

Key points:
- `and` binds tighter than `or`, so `true or false and false` is `true or (false and false)` = `true`
- Exponentiation is right-associative: `2^3^2` = `2^(3^2)` = `2^9` = `512`
- Unary minus binds tighter than exponentiation: `-1^2` = `-(1^2)` = `-1`
- When in doubt, use parentheses to make intent clear
