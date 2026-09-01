# Explanation for Exercise 31: Closures and Upvalues

A closure is a function that captures local variables from its enclosing scope. These captured variables are called upvalues. Each invocation of the enclosing function creates new upvalues, so each closure has independent state. This enables patterns like counters, generators, and encapsulation.
