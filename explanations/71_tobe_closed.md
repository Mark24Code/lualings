# Explanation for Exercise 71: To-be-Closed Variables

Lua 5.4+ introduced <close> variables. When a <close> variable goes out of scope, its __close metamethod is called. This is similar to Go's defer or C++'s RAII. Close order is reverse of declaration order. Essential for resource management.
