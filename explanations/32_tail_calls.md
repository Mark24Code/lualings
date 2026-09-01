# Explanation for Exercise 32: Tail Calls

Lua guarantees tail-call optimization. When a function's last action is calling another function (via `return f(args)`), Lua reuses the current stack frame instead of creating a new one. This means:
- No stack growth for tail calls
- Recursive algorithms can process arbitrarily large inputs
- The pattern `return f(args)` with nothing after it is a tail call

To detect tail calls, use `debug.getinfo(level).istailcall`. This returns true for tail-call frames.

Practical use: "Trampolining" — mutual recursion with tail calls avoids stack overflow, enabling algorithms like checking even/odd for very large numbers.
