# Explanation for Exercise 91: Coroutine Status and Inspection

coroutine.running() returns the current coroutine (or main thread) and whether it's the main thread. coroutine.isyieldable() checks if yielding is possible. The main thread cannot yield — this is a fundamental restriction.
