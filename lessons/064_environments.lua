-- Exercise 64: _ENV and Environments
-- 练习 64：_ENV 与环境
-- Every chunk has an _ENV variable that controls global name resolution.
-- 每个代码块都有一个 _ENV 变量，它控制全局名称的解析。
-- Global variables are actually _ENV.varname.
-- 全局变量实际上是 _ENV.varname。

-- Default _ENV is the global environment (_G)
-- 默认的 _ENV 是全局环境（_G）
assert(type(_G) == TODO)
assert(_ENV == _G)

-- Setting a global variable is actually setting _ENV.varname
-- 设置全局变量实际上是在设置 _ENV.varname
my_global = "hello"
assert(_ENV.my_global == TODO)

-- You can reassign _ENV to a new table
-- 你可以把 _ENV 重新赋值为一个新表
-- After this, new globals go into the new table
-- 之后，新的全局变量会进入新表
do
    local new_env = {}
    -- (In practice, load() is used to create chunks with custom _ENV,
    -- （实际上，load() 用于创建带有自定义 _ENV 的代码块，
    --  but the concept is: _ENV controls where globals are stored)
    --  但概念是：_ENV 控制全局变量存放的位置）

    -- Inside this scope, _ENV still points to the global environment
    -- 在这个作用域内，_ENV 仍然指向全局环境
    -- because we haven't reassigned it yet
    -- 因为我们还没有重新赋值它
    assert(_ENV == _G)
end

-- _ENV is a regular variable — you can shadow it
-- _ENV 是一个普通变量——你可以遮蔽它
do
    local _ENV = { x = 42 }  -- shadows the outer _ENV / 遮蔽外层的 _ENV
    assert(x == TODO)         -- x comes from our custom _ENV / x 来自我们自定义的 _ENV
end

-- After the block, the original _ENV is restored
-- 代码块结束后，原来的 _ENV 被恢复
assert(x == nil or x == "hello")  -- depends on whether we set it earlier / 取决于我们之前是否设置了它

-- Demonstrating that global access goes through _ENV
-- 演示全局访问是通过 _ENV 进行的
local function get_global()
    return _ENV.print  -- 'print' is looked up via _ENV / 'print' 是通过 _ENV 查找的
end
assert(get_global() == TODO)
