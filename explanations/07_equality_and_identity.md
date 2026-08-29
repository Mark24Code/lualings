# Explanation for Exercise 07: Equality and Identity

In Lua, == for numbers and strings compares by value. For tables, functions, threads, and userdata, == compares by identity (same object). Two tables with identical contents are not equal — they are different objects. Assignment copies the reference, not the data.
