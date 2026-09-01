# Explanation for Exercise 17: The Length Operator

The # operator returns the byte length of strings and the 'length' of table sequences. For arrays with consecutive integer keys starting at 1, # returns the number of elements. For tables with gaps or string keys, # is unreliable. Avoid using # on non-sequence tables.
