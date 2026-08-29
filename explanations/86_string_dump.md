# Explanation for Exercise 86: String.dump

string.dump serializes a Lua function to binary format. load() can restore it. This enables code caching and transmission. However, closures with upvalues cannot be dumped — only simple functions with no external references.
