-- Exercise 54: Lua 5.5 — __pairs Metamethod
-- 练习 54：Lua 5.5 —— __pairs 元方法
-- __pairs controls how pairs() iterates over a table.
-- __pairs 控制 pairs() 如何遍历表。
-- Note: ipairs() does not use metamethods — it uses its own built-in logic.
-- 注意：ipairs() 不使用元方法，它使用自己的内置逻辑。

local CustomRange = {}
CustomRange.__index = CustomRange

function CustomRange.new(start, stop)
    return setmetatable({ start = start, stop = stop }, CustomRange)
end

CustomRange.__pairs = function(self)
    local i = self.start - 1
    return function()
        i = i + 1
        if i <= self.stop then
            return i, i * 10
        end
    end
end

local range = CustomRange.new(1, 3)
local results = {}
for k, v in pairs(range) do
    results[k] = v
end
assert(results[1] == TODO)
assert(results[2] == TODO)
assert(results[3] == TODO)

-- ipairs() ignores __pairs and uses its own sequential logic
-- ipairs() 忽略 __pairs，使用自己的顺序逻辑
-- It iterates over consecutive integer keys starting at 1
-- 它从 1 开始遍历连续的整数键
-- Since our table has no numeric keys, ipairs finds nothing
-- 因为我们的表没有数值键，所以 ipairs 什么也找不到
local ipairs_count = 0
for i, v in ipairs(range) do
    ipairs_count = ipairs_count + 1
end
assert(ipairs_count == TODO)
