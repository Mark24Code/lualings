-- Exercise 64: Standard Library — string.pack/unpack
-- string.pack and string.unpack pack/unpack data into/from binary format.

-- Basic packing
local packed = string.pack("i4", 42)
assert(type(packed) == TODO)
assert(#packed == TODO)  -- 4 bytes for i4

-- Packing and unpacking round-trip
local val = string.unpack("i4", packed)
assert(val == TODO)

-- Packing multiple values
local data = string.pack("i4 i4 f", 1, 2, 3.14)
local v1, v2, v3 = string.unpack("i4 i4 f", data)
assert(v1 == TODO)
assert(v2 == TODO)
assert(math.abs(v3 - 3.14) < 0.01)

-- Pack size calculation
assert(string.packsize("i4") == TODO)
assert(string.packsize("i8") == TODO)

-- Big-endian packing
local big = string.pack(">i4", 256)
local little = string.pack("<i4", 256)
assert(big ~= little)
