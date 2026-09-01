# Explanation for Exercise 37: String Patterns

Lua patterns are NOT regular expressions. They use %d (digit), %a (alpha), %s (space), %w (alphanumeric), etc. Captures use parentheses. The escape character is %, not backslash. Patterns support + (one or more), - (zero or more, lazy), * (zero or more, greedy), ? (optional).
