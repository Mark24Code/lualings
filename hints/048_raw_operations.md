# Hints for Exercise 48: rawget, rawset, rawequal, rawlen

## Hint 1

rawget(t, key) bypasses __index.

## Hint 2

rawset(t, key, value) bypasses __newindex.

## Hint 3

rawequal(a, b) tests identity without metamethods. rawlen(t) bypasses __len.

