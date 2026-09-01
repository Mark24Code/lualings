-- Exercise 64: _ENV and Environments
-- Every chunk has an _ENV variable that controls global name resolution.
-- Global variables are actually _ENV.varname.

-- Default _ENV is the global environment (_G)
assert(type(_G) == TODO)
assert(_ENV == _G)

-- Setting a global variable is actually setting _ENV.varname
my_global = "hello"
assert(_ENV.my_global == TODO)

-- You can reassign _ENV to a new table
-- After this, new globals go into the new table
do
    local new_env = {}
    -- (In practice, load() is used to create chunks with custom _ENV,
    --  but the concept is: _ENV controls where globals are stored)

    -- Inside this scope, _ENV still points to the global environment
    -- because we haven't reassigned it yet
    assert(_ENV == _G)
end

-- _ENV is a regular variable — you can shadow it
do
    local _ENV = { x = 42 }  -- shadows the outer _ENV
    assert(x == TODO)         -- x comes from our custom _ENV
end

-- After the block, the original _ENV is restored
assert(x == nil or x == "hello")  -- depends on whether we set it earlier

-- Demonstrating that global access goes through _ENV
local function get_global()
    return _ENV.print  -- 'print' is looked up via _ENV
end
assert(get_global() == TODO)
