-- Exercise 96: Lua 5.5 — __index with Table Delegation
-- Using __index with a table creates a delegation chain.
-- This is the foundation of prototype-based OOP.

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
local Dog = setmetatable({}, { __index = Animal })
Dog.__index = Dog

function Dog.new(name)
    return setmetatable(Animal.new(name, "Woof"), Dog)
end

function Dog:fetch(item)
    return self.name .. " fetches the " .. item
end

-- Cat inherits from Animal
local Cat = setmetatable({}, { __index = Animal })
Cat.__index = Cat

function Cat.new(name)
    return setmetatable(Animal.new(name, "Meow"), Cat)
end

local rex = Dog.new("Rex")
assert(rex:speak() == TODO)      -- from Animal
assert(rex:fetch("ball") == TODO) -- from Dog

local kitty = Cat.new("Whiskers")
assert(kitty:speak() == TODO)    -- from Animal
