# Explanation for Exercise 30: Expression Values

In Lua, most constructs return values. The and/or pattern serves as a ternary expression: (condition) and value_if_true or value_if_false. Function calls in non-last position are adjusted to one value. Parentheses around multi-value expressions also force adjustment.
