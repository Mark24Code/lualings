# Hints for Exercise 15: Assignment Evaluation Order

## Hint 1

In a multiple assignment, ALL right-hand expressions are evaluated BEFORE any assignment.

## Hint 2

So i in a[i] is evaluated before i is updated.

## Hint 3

For x, y, z = y, z, x: the right side is fully evaluated first, then all assignments happen.

