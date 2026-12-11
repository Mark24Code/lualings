-- Exercise 45: Standard Library — string.pack/unpack
-- 练习 45：标准库 — string.pack/unpack
-- string.pack and string.unpack pack/unpack data into/from binary format.
-- string.pack 和 string.unpack 将数据打包为二进制格式或从中解包。

-- Basic packing
-- 基础打包
local packed = string.pack("i4", 42)
assert(type(packed) == TODO)
assert(#packed == TODO)  -- 4 bytes for i4 / i4 占 4 个字节

-- Packing and unpacking round-trip
-- 打包与解包的往返
local val = string.unpack("i4", packed)
assert(val == TODO)

-- Packing multiple values
-- 打包多个值
local data = string.pack("i4 i4 f", 1, 2, 3.14)
local v1, v2, v3 = string.unpack("i4 i4 f", data)
assert(v1 == TODO)
assert(v2 == TODO)
assert(math.abs(v3 - 3.14) < 0.01)

-- Pack size calculation
-- 打包大小计算
assert(string.packsize("i4") == TODO)
assert(string.packsize("i8") == TODO)

-- Big-endian packing
-- 大端序打包
local big = string.pack(">i4", 256)
local little = string.pack("<i4", 256)
assert(big ~= little)
