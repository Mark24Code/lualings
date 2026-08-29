# Explanation for Exercise 53: coroutine.wrap

coroutine.wrap creates a coroutine but returns a callable function instead of a thread. The function resumes the coroutine when called. Unlike resume, it doesn't return the boolean status code — errors propagate directly to the caller.
