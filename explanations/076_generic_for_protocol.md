# Explanation for Exercise 76: Generic-for Protocol

The generic-for protocol: for vars in iterator_func, state, initial_index do...end. The iterator receives the state and previous index, returning the next index and value (or nil to stop). ipairs, pairs, and coroutine.wrap all implement this protocol.
