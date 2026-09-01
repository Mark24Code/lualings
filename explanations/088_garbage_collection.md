# Explanation for Exercise 88: Garbage Collection

Lua's garbage collector manages memory automatically. collectgarbage() provides control: 'count' returns memory usage, 'collect' forces collection, 'isrunning' checks status. Lua 5.5 defaults to generational GC mode.
