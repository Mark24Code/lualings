# Explanation for Exercise 49: pcall and xpcall

pcall(fn, ...) calls fn in protected mode. On success, it returns true plus fn's return values. On error, it returns false plus the error object. xpcall(fn, handler) is similar but calls handler with the error object, allowing error transformation or traceback collection.
