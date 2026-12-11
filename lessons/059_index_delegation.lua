-- Exercise 59: Lua 5.5 — __index with Table Delegation
-- 练习 59：Lua 5.5 —— 使用表委托的 __index
-- Using __index with a table creates a delegation chain.
-- 将 __index 设为一个表会创建委托链。
-- This is the foundation of prototype-based OOP.
-- 这是基于原型的面向对象的基础。

local Animal = {}
Animal.__index = Animal

function Animal.new(name, sound)
    return setmetatable({ name = name, sound = sound }, Animal)
end

function Animal:speak()
    return self.name .. " says " .. self.sound .. "!"
end

function Animal:__tostring()
    return self:speak()
end

-- Dog inherits from Animal
-- Dog 继承自 Animal
local Dog = setmetatable({}, { __index = Animal })
Dog.__index = Dog

function Dog.new(name)
    return setmetatable(Animal.new(name, "Woof"), Dog)
end

function Dog:fetch(item)
    return self.name .. " fetches the " .. item
end

-- Cat inherits from Animal
-- Cat 继承自 Animal
local Cat = setmetatable({}, { __index = Animal })
Cat.__index = Cat

function Cat.new(name)
    return setmetatable(Animal.new(name, "Meow"), Cat)
end

local rex = Dog.new("Rex")
assert(rex:speak() == TODO)      -- from Animal / 来自 Animal
assert(rex:fetch("ball") == TODO) -- from Dog / 来自 Dog

local kitty = Cat.new("Whiskers")
assert(kitty:speak() == TODO)    -- from Animal / 来自 Animal
