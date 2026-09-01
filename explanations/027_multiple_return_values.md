# Explanation for Exercise 27: Multiple Return Values

Lua functions can return multiple values. In a direct assignment (local a, b, c = f()), all values are kept. If there are fewer variables than return values, extra values are discarded. If there are more variables than values, extra variables get nil. This is fundamental to Lua's design.
