# Explanation for Exercise 19: Nil and Table Entries

Accessing a table key that doesn't exist returns nil. Setting a key to nil removes that entry from the table. The pairs() function only iterates over existing (non-nil) entries. This is how Lua tables handle optional fields.
