-- Exercise 18: pairs vs ipairs
-- pairs() iterates over ALL key-value entries.
-- ipairs() iterates over the SEQUENCE (consecutive integer keys starting at 1).

local t = {10, 20, 30, name = "Lua", version = 5.5}

-- ipairs stops at the first nil/missing integer key
local ipairs_result = {}
for i, v in ipairs(t) do
    ipairs_result[i] = v
end
assert(#ipairs_result == TODO)

-- pairs visits every key-value pair (order not guaranteed for non-sequences)
local pairs_keys = {}
for k, v in pairs(t) do
    pairs_keys[tostring(k)] = true
end
assert(pairs_keys["1"] == TODO)
assert(pairs_keys["name"] == TODO)
assert(pairs_keys["2"] == TODO)

-- ipairs only follows the integer sequence
local sparse = {1, 2, nil, 4}
local sparse_ipairs = {}
for i, v in ipairs(sparse) do
    sparse_ipairs[#sparse_ipairs + 1] = v
end
-- ipairs stops at index 2 because index 3 is nil
assert(#sparse_ipairs == TODO)
