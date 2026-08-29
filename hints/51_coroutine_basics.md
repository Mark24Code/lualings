# Hints for Exercise 51: Coroutine Basics

## Hint 1

coroutine.create(fn) creates a coroutine. coroutine.resume(co) starts/resumes it.

## Hint 2

coroutine.yield() suspends the coroutine. coroutine.status(co) returns 'running', 'suspended', or 'dead'.

## Hint 3

After a coroutine returns, it's 'dead' and cannot be resumed.

