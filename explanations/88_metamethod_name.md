# Explanation for Exercise 88: __name Metamethod

The __name metamethod provides a string name for the metatable. It affects tostring() output (if __tostring is not defined) and error messages. type() still returns 'table'. This helps with debugging by providing meaningful names.
