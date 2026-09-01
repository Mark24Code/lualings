-- Exercise 98: Lua 5.5 — Table Insert/Remove Patterns
-- Common table manipulation patterns.

-- Stack (LIFO)
local stack = {}
table.insert(stack, "a")  -- push
table.insert(stack, "b")
table.insert(stack, "c")

assert(table.remove(stack) == TODO)  -- pop: "c"
assert(table.remove(stack) == TODO)  -- pop: "b"

-- Queue (FIFO) - using table.insert and table.remove at position 1
local queue = {}
table.insert(queue, "first")
table.insert(queue, "second")
table.insert(queue, "third")

assert(table.remove(queue, 1) == TODO)  -- dequeue: "first"
assert(table.remove(queue, 1) == TODO)  -- dequeue: "second"

-- Deque (double-ended queue)
local deque = {}
table.insert(deque, 1, "front")   -- insert at front
table.insert(deque, "back")       -- insert at back
table.insert(deque, 1, "very_front")

assert(table.remove(deque) == TODO)      -- remove from back
assert(table.remove(deque, 1) == TODO)   -- remove from front

-- Insert in sorted position
local sorted = {1, 3, 5, 7}
local function sorted_insert(t, val)
    for i = #t, 1, -1 do
        if t[i] <= val then
            table.insert(t, i + 1, val)
            return
        end
    end
    table.insert(t, 1, val)
end

sorted_insert(sorted, 4)
assert(table.concat(sorted, ",") == TODO)
