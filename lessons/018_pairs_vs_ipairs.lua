-- Exercise 18: pairs vs ipairs
-- 练习 18：pairs 与 ipairs
-- pairs() iterates over ALL key-value entries.
-- pairs() 会遍历所有的键值条目。
-- ipairs() iterates over the SEQUENCE (consecutive integer keys starting at 1).
-- ipairs() 遍历序列（从 1 开始的连续整数键）。

local t = {10, 20, 30, name = "Lua", version = 5.5}

-- ipairs stops at the first nil/missing integer key
-- ipairs 在遇到第一个 nil/缺失的整数键时停止
local ipairs_result = {}
for i, v in ipairs(t) do
    ipairs_result[i] = v
end
assert(#ipairs_result == TODO)

-- pairs visits every key-value pair (order not guaranteed for non-sequences)
-- pairs 会访问每一个键值对（非序列表的顺序不保证）
local pairs_keys = {}
for k, v in pairs(t) do
    pairs_keys[tostring(k)] = true
end
assert(pairs_keys["1"] == TODO)
assert(pairs_keys["name"] == TODO)
assert(pairs_keys["2"] == TODO)

-- ipairs only follows the integer sequence
-- ipairs 只遍历整数序列
local sparse = {1, 2, nil, 4}
local sparse_ipairs = {}
for i, v in ipairs(sparse) do
    sparse_ipairs[#sparse_ipairs + 1] = v
end
-- ipairs stops at index 2 because index 3 is nil
-- ipairs 在索引 2 停止，因为索引 3 是 nil
assert(#sparse_ipairs == TODO)
