# Hints for Exercise 71: coroutine.wrap

## Hint 1

wrap returns a function, not a thread.

## Hint 2

The function resumes the coroutine when called.

## Hint 3

Unlike resume, wrap does NOT return the boolean status — errors propagate directly.

