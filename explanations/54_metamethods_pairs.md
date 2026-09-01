# Explanation for Exercise 54: __pairs Metamethod

The __pairs metamethod controls how pairs() iterates over a table. Define it to provide custom iteration. __pairs receives the table and should return an iterator function, state, and initial value. Note: ipairs() does not use metamethods — it uses its own built-in sequential logic.
