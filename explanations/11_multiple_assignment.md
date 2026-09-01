# Explanation for Exercise 11: Multiple Assignment

Lua supports multiple assignment: a, b, c = 1, 2, 3. If there are fewer values than variables, extra variables get nil. If there are more values than variables, extra values are discarded. All right-hand expressions are fully evaluated before any assignment occurs.
