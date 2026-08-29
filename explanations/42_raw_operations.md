# Explanation for Exercise 42: rawget, rawset, rawequal, rawlen

These functions bypass metamethods for direct table access. rawget reads without __index, rawset writes without __newindex, rawequal tests identity without __eq, and rawlen returns the raw length without __len. Essential for implementing metamethods correctly.
