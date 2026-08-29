# Explanation for Exercise 09: Assignment Evaluation Order

In Lua's multiple assignment, all right-hand expressions are evaluated before any assignment. So i, a[i] = i+1, 20 evaluates i (getting 3), then evaluates a[i] (getting a[3]), then assigns 4 to i and 20 to a[3]. The swap x, y = y, x works because both right-side values are captured first.
