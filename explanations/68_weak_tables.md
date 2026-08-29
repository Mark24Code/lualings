# Explanation for Exercise 68: Weak Tables

Weak tables let the garbage collector reclaim entries. Set __mode in the metatable: 'v' for weak values, 'k' for weak keys, 'kv' for both. When only weak references remain, the GC collects the object. Essential for caches and memoization.
