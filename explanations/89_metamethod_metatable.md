# Explanation for Exercise 89: __metatable Metamethod

The __metatable metamethod controls what getmetatable() returns. If set, getmetatable returns that value instead of the actual metatable. This provides read protection. setmetatable may or may not respect __metatable depending on context.
