-- Exercise 44: The require Function
-- require loads and initializes a module, returning its return value.
-- Modules are cached: require only runs the module file once.

-- require uses package.path to find Lua modules
local math = require("math")
assert(type(math) == TODO)
assert(math.pi == TODO)

-- The returned value is cached
local math2 = require("math")
assert(math == math2)

-- require returns whatever the module returns
local string_mod = require("string")
assert(type(string_mod) == TODO)

-- For standard libraries, require returns the library table
local table_mod = require("table")
assert(type(table_mod.insert) == TODO)

-- You can alias modules
local io_mod = require("io")
assert(io_mod == io)
