# Explanation for Exercise 91: Generational GC

Lua 5.5 defaults to generational GC. collectgarbage('generational') and collectgarbage('incremental') switch modes. You can tune parameters with collectgarbage('param', name, value). Generational GC is more efficient for programs that allocate many short-lived objects.
