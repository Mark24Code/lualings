-- Exercise 54: Lua 5.5 — __pairs Metamethod
-- __pairs controls how pairs() iterates over a table.
-- Note: ipairs() does not use metamethods — it uses its own built-in logic.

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
-- It iterates over consecutive integer keys starting at 1
-- Since our table has no numeric keys, ipairs finds nothing
local ipairs_count = 0
for i, v in ipairs(range) do
    ipairs_count = ipairs_count + 1
end
assert(ipairs_count == TODO)
