# Explanation for Exercise 55: Closures as Iterators

Closures make excellent iterators. The enclosing function creates state (upvalues), and the returned function maintains that state across calls. Return nil to signal the end. This pattern enables range iterators, sliding windows, and more.
