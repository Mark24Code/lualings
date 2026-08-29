# Explanation for Exercise 69: Finalization (__gc)

The __gc metamethod is called when a table is garbage collected. It enables cleanup of external resources. The metatable must have __gc set BEFORE the table is first used as a metatable. Setting it later doesn't work — the object won't be marked for finalization.
