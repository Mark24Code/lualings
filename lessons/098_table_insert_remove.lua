-- Exercise 98: Lua 5.5 — Table Insert/Remove Patterns
-- 练习 98：Lua 5.5 —— 表插入/移除模式
-- Common table manipulation patterns.
-- 常见的表操作模式。

-- Stack (LIFO)
-- 栈（后进先出）
local stack = {}
table.insert(stack, "a")  -- push / 压入
table.insert(stack, "b")
table.insert(stack, "c")

assert(table.remove(stack) == TODO)  -- pop: "c" / 弹出："c"
assert(table.remove(stack) == TODO)  -- pop: "b" / 弹出："b"

-- Queue (FIFO) - using table.insert and table.remove at position 1
-- 队列（先进先出）—— 在第 1 个位置使用 table.insert 和 table.remove
local queue = {}
table.insert(queue, "first")
table.insert(queue, "second")
table.insert(queue, "third")

assert(table.remove(queue, 1) == TODO)  -- dequeue: "first" / 出队："first"
assert(table.remove(queue, 1) == TODO)  -- dequeue: "second" / 出队："second"

-- Deque (double-ended queue)
-- 双端队列
local deque = {}
table.insert(deque, 1, "front")   -- insert at front / 在队首插入
table.insert(deque, "back")       -- insert at back / 在队尾插入
table.insert(deque, 1, "very_front")

assert(table.remove(deque) == TODO)      -- remove from back / 从队尾移除
assert(table.remove(deque, 1) == TODO)   -- remove from front / 从队首移除

-- Insert in sorted position
-- 在有序位置插入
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
