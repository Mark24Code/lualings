# Explanation for Exercise 18: pairs vs ipairs

ipairs() iterates over table sequences, starting at index 1 and stopping at the first nil key. pairs() iterates over all key-value pairs (order not guaranteed for non-sequences). Use ipairs for arrays, pairs for dictionaries or mixed tables.
