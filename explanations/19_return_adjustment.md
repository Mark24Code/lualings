# Explanation for Exercise 19: Return Value Adjustment

Lua adjusts the number of returned values based on context. When a multi-value function call is not the last expression, only the first value is used. When it IS the last expression, all values are kept. Parentheses around a multi-value expression force adjustment to one value.
