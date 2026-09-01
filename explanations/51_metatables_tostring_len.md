# Explanation for Exercise 51: __tostring and __len

The __tostring metamethod controls the string representation of a table (used by tostring() and print()). The __len metamethod controls what # returns. Without these metamethods, tables print as 'table: address' and # returns the sequence length.
