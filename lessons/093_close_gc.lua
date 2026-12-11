-- Exercise 93: Lua 5.5 — __gc and __close Interaction
-- 练习 93：Lua 5.5 —— __gc 与 __close 的交互
-- Understanding how finalization and closeable variables work together.
-- 理解终结与可关闭变量如何协同工作。

local log = {}

-- A resource with both __close and __gc
-- 一个同时具有 __close 和 __gc 的资源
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
-- 离开作用域时，__close 会立即运行
assert(log[1] == TODO)
assert(log[2] == TODO)

-- __gc runs during garbage collection (may not run if no GC)
-- __gc 在垃圾回收期间运行（如果没有垃圾回收，可能不会运行）
collectgarbage("collect")

-- __gc may have been called, or may not (depends on GC timing)
-- __gc 可能已被调用，也可能没有（取决于垃圾回收的时机）
-- The key point is __close runs deterministically
-- 关键在于 __close 会确定性地运行
assert(#log >= TODO)
