-- Exercise 47: _ENV and Environments
-- Every chunk has an _ENV variable that controls global name resolution.
-- Global variables are actually _ENV.varname.

-- Default _ENV is the global environment
assert(type(_G) == TODO)
assert(_ENV == _G)

-- You can create a new environment
local env = { my_global = "hello" }
local chunk, err = load('return my_global', nil, "t", env)
assert(chunk ~= nil)
assert(chunk() == TODO)

-- The chunk can't see the real globals in a restricted environment
local restricted_env = {}
local f, err2 = load('return print("hello")', nil, "t", restricted_env)
-- This will fail because 'print' is not in restricted_env
assert(f == TODO)  -- f is nil, err2 contains error message

-- A more permissive environment
local safe_env = { print = print, tostring = tostring }
local g, err3 = load('return tostring(42)', nil, "t", safe_env)
assert(g ~= nil)
assert(g() == TODO)
