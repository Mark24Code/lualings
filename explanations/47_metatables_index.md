# Explanation for Exercise 47: Metatables and __index

The __index metamethod is triggered when you access a key that doesn't exist in a table. It can be a function (called with the table and key) or another table (Lua looks up the key in that table). This is the foundation of prototype-based OOP and default values in Lua.
