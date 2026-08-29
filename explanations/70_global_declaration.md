# Explanation for Exercise 70: Lua 5.5 — Global Declaration Mode

Lua 5.5 introduced 'global' declarations. Inside a block with 'global x, y', all free names must be declared — using undeclared names is an error. Outside such blocks, Lua remains global-by-default. This helps catch typos and undeclared globals.
