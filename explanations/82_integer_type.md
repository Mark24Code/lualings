# Explanation for Exercise 82: Integer Type

Lua 5.5 distinguishes integers and floats. math.type() returns 'integer' or 'float'. Literal numbers without decimal points or exponents are integers (if they fit). Division always produces floats. Floor division produces integers.
