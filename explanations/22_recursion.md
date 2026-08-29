# Explanation for Exercise 22: Recursion

Lua functions can call themselves (direct recursion). For mutual recursion, you may need forward declaration (using local f; f = function... end). Lua optimizes tail calls, so a function whose last action is calling another function doesn't grow the stack.
