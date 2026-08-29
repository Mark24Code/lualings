# Explanation for Exercise 10: Local Variables

Lua is global-by-default: any assignment without 'local' creates or modifies a global variable. Use 'local' to create variables with limited scope. Blocks (do...end) create new scopes. A local declaration shadows any outer variable with the same name for the duration of the inner block.
