# Explanation for Exercise 79: load and loadfile

load(string) compiles a Lua string into a function without executing it. Returns nil plus an error message on syntax errors. You can restrict what the loaded code can access by passing a custom environment table. loadfile does the same for files.
