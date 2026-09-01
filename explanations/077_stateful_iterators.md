# Explanation for Exercise 77: Stateful vs Stateless Iterators

Stateless iterators (like ipairs) receive the state and previous index from the for loop. Stateful iterators use closures to maintain their own state between calls. Stateful iterators are simpler to implement but can't be shared between multiple for loops.
