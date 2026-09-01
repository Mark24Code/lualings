# Explanation for Exercise 02: nil

In Lua, nil and false are the only values that test as false. All other values (including 0, '', and any table) are truthy. Accessing a table key that doesn't exist returns nil. This is how Lua tables implement optional fields.
