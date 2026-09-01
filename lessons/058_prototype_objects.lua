-- Exercise 58: Prototype-style Objects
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

-- Method lookup goes through __index
-- When we call rex:bark(), Lua finds 'bark' in Dog (via __index)
assert(getmetatable(rex) == TODO)  -- metatable is Dog

-- The : syntax passes 'self' automatically
-- rex:bark() is equivalent to Dog.bark(rex)
assert(Dog.bark(rex) == rex:bark())

-- Objects are independent — changing one doesn't affect others
local fido = Dog.new("Fido", "Beagle")
assert(fido:bark() ~= rex:bark())
