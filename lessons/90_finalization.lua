-- Exercise 90: Finalization (__gc)
-- The __gc metamethod is called when a table is garbage collected.
-- The table must have __gc set BEFORE being used as a metatable.

local finalized = {}

local mt = {
    __gc = function(self)
        finalized[self.name] = true
    end
}

-- Create objects that will be finalized
for i = 1, 3 do
    local obj = setmetatable({ name = "obj_" .. i }, mt)
end

-- Force garbage collection
collectgarbage("collect")
collectgarbage("collect")  -- finalizers may need two cycles

-- Check which objects were finalized
assert(finalized["obj_1"] == TODO)
assert(finalized["obj_2"] == TODO)
assert(finalized["obj_3"] == TODO)

-- Note: __gc is only called for tables that had the metatable
-- set BEFORE first use. Setting __gc after the fact won't work.
local late_mt = {}
local obj = setmetatable({ name = "late" }, late_mt)
late_mt.__gc = function(self) finalized[self.name] = true end

collectgarbage("collect")
assert(finalized["late"] == TODO)  -- NOT finalized!
