-- Exercise 90: Finalization (__gc)
-- 练习 90：终结（__gc）
-- The __gc metamethod is called when a table is garbage collected.
-- 当一个表被垃圾回收时，会调用 __gc 元方法。
-- The table must have __gc set BEFORE being used as a metatable.
-- 必须在表被用作元表之前就设置好 __gc。

local finalized = {}

local mt = {
    __gc = function(self)
        finalized[self.name] = true
    end
}

-- Create objects that will be finalized
-- 创建将被终结的对象
for i = 1, 3 do
    local obj = setmetatable({ name = "obj_" .. i }, mt)
end

-- Force garbage collection
-- 强制执行垃圾回收
collectgarbage("collect")
collectgarbage("collect")  -- finalizers may need two cycles / 终结器可能需要两轮回收

-- Check which objects were finalized
-- 检查哪些对象已被终结
assert(finalized["obj_1"] == TODO)
assert(finalized["obj_2"] == TODO)
assert(finalized["obj_3"] == TODO)

-- Note: __gc is only called for tables that had the metatable
-- 注意：只有那些拥有元表的表才会调用 __gc
-- set BEFORE first use. Setting __gc after the fact won't work.
-- 也就是在首次使用之前就设置好。事后才设置 __gc 不会生效。
local late_mt = {}
local obj = setmetatable({ name = "late" }, late_mt)
late_mt.__gc = function(self) finalized[self.name] = true end

collectgarbage("collect")
assert(finalized["late"] == TODO)  -- NOT finalized! / 未被终结！
