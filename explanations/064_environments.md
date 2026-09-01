# Explanation for Exercise 64: _ENV and Environments

Every chunk has an _ENV variable that controls how free names (global variables) are resolved. By default, _ENV is the global table _G. You can create restricted environments by passing a custom table to load(), limiting what the code can access.
