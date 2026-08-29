# Explanation for Exercise 23: if/elseif/else

Lua's if statement: if cond then...elseif cond then...else...end. Any value that is not nil or false tests as true. This means 0, '', and any table are all truthy. Unlike some languages, Lua has no separate boolean conversion — the raw value is used.
