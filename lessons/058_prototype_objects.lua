-- Exercise 58: Prototype-style Objects
-- 练习 58：原型风格的对象
-- Lua uses metatables for OOP. The metatable acts as the prototype.
-- Lua 使用元表实现面向对象。元表充当原型。
-- When a key isn't found, Lua looks it up in the metatable's __index.
-- 当找不到某个键时，Lua 会在元表的 __index 中查找它。

local Dog = {}
Dog.__index = Dog

function Dog.new(name, breed)
    local self = setmetatable({}, Dog)
    self.name = name
    self.breed = breed
    return self
end

function Dog:bark()
    return self.name .. " says: Woof!"
end

function Dog:info()
    return self.name .. " is a " .. self.breed
end

local rex = Dog.new("Rex", "German Shepherd")
assert(rex:bark() == TODO)
assert(rex:info() == TODO)

-- Method lookup goes through __index
-- 方法查找通过 __index 进行
-- When we call rex:bark(), Lua finds 'bark' in Dog (via __index)
-- 当我们调用 rex:bark() 时，Lua 在 Dog 中找到 'bark'（通过 __index）
assert(getmetatable(rex) == TODO)  -- metatable is Dog / 元表是 Dog

-- The : syntax passes 'self' automatically
-- : 语法会自动传入 'self'
-- rex:bark() is equivalent to Dog.bark(rex)
-- rex:bark() 等价于 Dog.bark(rex)
assert(Dog.bark(rex) == rex:bark())

-- Objects are independent — changing one doesn't affect others
-- 对象彼此独立，修改一个不会影响其他对象
local fido = Dog.new("Fido", "Beagle")
assert(fido:bark() ~= rex:bark())
