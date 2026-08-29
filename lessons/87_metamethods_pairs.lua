-- Exercise 87: Lua 5.5 — __pairs and __ipairs Metamethods
-- __pairs and __ipairs control how pairs() and ipairs() iterate.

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

-- __ipairs for sequential iteration
CustomRange.__ipairs = function(self)
    local i = 0
    return function()
        i = i + 1
        if i <= self.stop then
            return i, self.start + i - 1
        end
    end, nil, 0
end

local ipairs_results = {}
for i, v in ipairs(range) do
    ipairs_results[i] = v
end
assert(ipairs_results[1] == TODO)
assert(ipairs_results[3] == TODO)
