# Explanation for Exercise 60: dofile and Dynamic Execution

load() compiles code into a function. You can pass a custom environment to control global name resolution. If the environment doesn't contain a needed global, the code will fail. This enables sandboxed execution.
