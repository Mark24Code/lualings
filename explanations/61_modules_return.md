# Explanation for Exercise 61: Modules and Return Values

A Lua module is typically a file that returns a table containing its public functions and values. The require function returns this table. While tables are conventional, a module can return any value. The pattern: local M = {}; function M.foo() ... end; return M
