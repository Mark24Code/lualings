# Explanation for Exercise 56: __metatable Field

The __metatable field in a metatable controls what getmetatable() returns. If set, getmetatable returns that value instead of the actual metatable. This provides read protection — code outside the module cannot access or modify the real metatable. Note: __metatable is a plain field, not a metamethod. It doesn't define behavior for any operator — it's just metadata that getmetatable() checks.
