-- Exercise 90: Lua 5.5 — __gc and __close Interaction
-- Understanding how finalization and closeable variables work together.

local log = {}

-- A resource with both __close and __close
local function make_resource(name)
    return setmetatable({ name = name }, {
        __close = function(self)
            log[#log + 1] = "close:" .. self.name
        end,
        __gc = function(self)
            log[#log + 1] = "gc:" .. self.name
        end
    })
end

do
    local r1 <close> = make_resource("A")
    local r2 <close> = make_resource("B")
end

-- __close runs immediately when leaving scope
assert(log[1] == TODO)
assert(log[2] == TODO)

-- __gc runs during garbage collection (may not run if no GC)
collectgarbage("collect")

-- __gc may have been called, or may not (depends on GC timing)
-- The key point is __close runs deterministically
assert(#log >= TODO)
