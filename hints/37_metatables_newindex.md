# Hints for Exercise 37: __newindex Metamethod

## Hint 1

__newindex is called when you ASSIGN to a key that doesn't exist.

## Hint 2

It is NOT called for keys that already exist in the table.

## Hint 3

Use rawset() to bypass __newindex.

