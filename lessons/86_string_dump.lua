-- Exercise 86: Lua 5.5 — String.dump and Binary Chunks
-- string.dump creates a binary representation of a Lua function.

-- Dump a simple function
local function add(a, b)
    return a + b
end

local dumped = string.dump(add)
assert(type(dumped) == TODO)
assert(#dumped > TODO)

-- Load the dumped function back
local loaded, err = load(dumped)
assert(loaded ~= nil)
assert(loaded(2, 3) == TODO)

-- Verify it behaves identically
assert(loaded(10, 20) == add(10, 20))

-- Closures with upvalues cannot be dumped
local function make_adder(n)
    return function(x) return x + n end
end

local ok, err = pcall(string.dump, make_adder(5))
assert(ok == TODO)  -- error: cannot dump closures with upvalues
