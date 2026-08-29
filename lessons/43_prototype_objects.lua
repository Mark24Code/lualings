-- Exercise 43: Prototype-style Objects
-- Lua uses metatables for OOP. The metatable acts as the prototype.
-- When a key isn't found, Lua looks it up in the metatable's __index.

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

-- Inheritance: create a subclass
local Puppy = setmetatable({}, { __index = Dog })
Puppy.__index = Puppy

function Puppy.new(name, breed)
    local self = Dog.new(name, breed)
    self.is_puppy = true
    return setmetatable(self, Puppy)
end

function Puppy:play()
    return self.name .. " plays!"
end

local buddy = Puppy.new("Buddy", "Labrador")
assert(buddy:bark() == TODO)     -- inherited from Dog
assert(buddy:play() == TODO)     -- own method
assert(buddy.is_puppy == TODO)
