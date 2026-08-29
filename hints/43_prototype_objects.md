# Hints for Exercise 43: Prototype-style Objects

## Hint 1

The metatable acts as the prototype. __index delegates lookups to it.

## Hint 2

Dog.__index = Dog means 'look up missing keys in Dog'.

## Hint 3

For inheritance, set the subclass's __index to the superclass.

