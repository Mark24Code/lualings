# Explanation for Exercise 06: tostring() and tonumber()

tostring() converts any Lua value to a string. tonumber() converts a string (or number) to a number, returning nil for invalid input. tonumber() understands hexadecimal (0xFF = 255) and scientific notation (1e3 = 1000). These are essential for converting between types.
