# Explanation for Exercise 03: Booleans and Truthiness

Lua uses 'not', 'and', 'or' as logical operators. 'and' returns the first false/nil value, or the last value if all are truthy. 'or' returns the first truthy value, or the last value if all are false/nil. This means 'x and y' returns y if x is truthy, and 'x or y' returns x if x is truthy.
