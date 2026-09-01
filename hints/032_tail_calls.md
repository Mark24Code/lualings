# Hints for Exercise 32: Tail Calls

## Hint 1

A tail call is "return f(args)" — the function call is the very last thing before return.

## Hint 2

Tail calls don't consume stack space. This means you can write recursive functions that would otherwise overflow the stack.

## Hint 3

The syntax "return f(args)" (with nothing after the call) is what makes it a tail call. If you write "return f(args) + 1", it's NOT a tail call.
