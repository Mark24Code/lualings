# Explanation for Exercise 49: __newindex Metamethod

The __newindex metamethod is triggered when you assign to a key that doesn't exist in a table. It receives the table, key, and value. It's NOT triggered for existing keys. Use rawset() to bypass __newindex. This enables validation, logging, or redirecting assignments.
