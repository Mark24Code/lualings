# Hints for Exercise 69: Finalization (__gc)

## Hint 1

__gc is called when a table is garbage collected.

## Hint 2

The metatable must have __gc set BEFORE being used as a metatable.

## Hint 3

Setting __gc after the fact won't mark the object for finalization.

