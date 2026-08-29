# Explanation for Exercise 13: Table References

Tables (and functions) are objects in Lua. Variables hold references to them, not the data itself. Assigning a table to another variable creates another reference to the same table. Modifying through one reference affects all references. But creating a new table creates a new independent object.
