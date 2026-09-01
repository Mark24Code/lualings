# Explanation for Exercise 38: String Captures

Captures in Lua patterns extract substrings. Each pair of parentheses defines a capture. string.match returns the first capture (or the full match if none). Multiple captures return multiple values. In gsub, captures can be referenced as %1, %2, etc. in the replacement string.
