# Explanation for Exercise 58: Prototype-style Objects

Lua implements OOP using metatables. The __index metamethod delegates method lookups to the class table. For inheritance, set the subclass's metatable to point to the superclass. This creates a prototype chain where methods are found by delegation.
