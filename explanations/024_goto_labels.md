# Explanation for Exercise 24: goto and Labels

Lua supports goto with labels declared as ::name::. The goto statement transfers control to a visible label. A goto cannot jump into a new scope (past a local declaration). Labels are visible in their entire block, except inside nested functions.
