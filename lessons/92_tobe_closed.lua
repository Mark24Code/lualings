-- Exercise 92: Lua 5.5 — To-be-Closed Variables
-- Lua 5.4+ introduced '<close>' variables that are automatically
-- closed when they go out of scope (similar to Go's defer or RAII).

-- The <close> attribute runs __close metamethod when leaving scope
local function make_resource(name)
    local resource = setmetatable({ name = name, closed = false }, {
        __close = function(self)
            self.closed = true
        end
    })
    return resource
end

do
    local r <close> = make_resource("test")
    assert(r.name == TODO)
    assert(r.closed == TODO)
end
-- r is now closed
-- (We can't access r outside the block, but if we could,
-- r.closed would be true)

-- Multiple closeable variables
local log = {}
do
    local a <close> = setmetatable({ id = 1 }, {
        __close = function(self) log[#log + 1] = "closed_" .. self.id end
    })
    local b <close> = setmetatable({ id = 2 }, {
        __close = function(self) log[#log + 1] = "closed_" .. self.id end
    })
end
assert(#log == TODO)
-- Close order is reverse declaration order
assert(log[1] == TODO)
assert(log[2] == TODO)
