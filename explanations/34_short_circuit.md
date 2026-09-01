# Explanation for Exercise 34: Short-Circuit Evaluation

Lua's 'and' and 'or' short-circuit: they return one of their operands without evaluating the other. 'and' returns the first false value or the last value. 'or' returns the first truthy value or the last value. This enables patterns like 'x or default' for default values.
