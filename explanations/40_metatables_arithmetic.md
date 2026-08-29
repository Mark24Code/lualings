# Explanation for Exercise 40: Arithmetic Metamethods

Lua calls metamethods when arithmetic operators are used on values that don't support them natively. __add for +, __sub for -, __mul for *, __div for /, __mod for %, __pow for ^, __idiv for //, __unm for unary -. Each receives the operands and returns the result.
