# Explanation for Exercise 48: error and assert

error(msg) raises an error and never returns. assert(cond, msg) checks a condition and raises an error if it's false/nil. assert(1==1) is a no-op. assert(false, 'oops') raises an error with the message 'oops'. These are fundamental for input validation.
