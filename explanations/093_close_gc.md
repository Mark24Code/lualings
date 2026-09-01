# Explanation for Exercise 93: __gc and __close Interaction

__close runs deterministically when a <close> variable goes out of scope. __gc runs during garbage collection (timing depends on GC). __close is preferred for resource management because it's predictable. __gc is a fallback for cleanup.
