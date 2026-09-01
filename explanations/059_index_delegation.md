# Explanation for Exercise 59: __index with Table Delegation

Using __index with a table creates delegation: missing keys are looked up in the table. For inheritance, set the subclass's metatable so __index points to the superclass. Methods are found by traversing this chain.
