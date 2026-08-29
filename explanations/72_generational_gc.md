# Explanation for Exercise 72: Generational GC

Lua 5.5 defaults to generational GC. collectgarbage('generational') and collectgarbage('incremental') switch modes. You can tune parameters with setpause and setstepmul. Generational GC is more efficient for programs that allocate many short-lived objects.
