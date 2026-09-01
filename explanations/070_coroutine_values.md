# Explanation for Exercise 70: Coroutine Values

Values flow between resume and yield. The first resume passes arguments to the coroutine function. Each yield returns its values to the corresponding resume. resume returns true plus the values, or false plus an error object on failure.
