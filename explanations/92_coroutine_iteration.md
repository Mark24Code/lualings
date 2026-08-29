# Explanation for Exercise 92: Coroutine Iteration Pattern

Coroutines integrate with the generic-for protocol via coroutine.wrap. This creates generator functions that produce values on demand. The coroutine.yield produces values, and the for loop consumes them until the coroutine dies.
