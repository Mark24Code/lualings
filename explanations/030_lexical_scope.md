# Explanation for Exercise 30: Lexical Scope

Lua is lexically scoped. A variable's scope starts after its declaration and ends at the last statement of the innermost block containing it. Functions defined inside a scope can access local variables from that scope — these are called upvalues. Each loop iteration creates new loop variables.
