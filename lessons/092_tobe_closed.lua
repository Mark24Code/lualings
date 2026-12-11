-- Exercise 92: Lua 5.5 — To-be-Closed Variables
-- 练习 92：Lua 5.5 —— 待关闭变量
-- Lua 5.4+ introduced '<close>' variables that are automatically
-- Lua 5.4+ 引入了 '<close>' 变量，它们会在离开作用域时自动
-- closed when they go out of scope (similar to Go's defer or RAII).
-- 关闭（类似于 Go 的 defer 或 RAII）。

-- The <close> attribute runs __close metamethod when leaving scope
-- <close> 属性会在离开作用域时运行 __close 元方法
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
-- r 现在已关闭
-- (We can't access r outside the block, but if we could,
-- （我们在代码块外无法访问 r，但如果可以访问，
-- r.closed would be true)
-- r.closed 就会是 true）

-- Multiple closeable variables
-- 多个可关闭变量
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
-- 关闭顺序与声明顺序相反
assert(log[1] == TODO)
assert(log[2] == TODO)
