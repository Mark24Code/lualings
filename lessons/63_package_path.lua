-- Exercise 63: package.path and Module Search
-- Lua uses package.path to locate Lua modules.
-- package.cpath is used for C modules.

-- package.path is a template string with ? as the module name placeholder
assert(type(package.path) == TODO)
assert(package.path:find("%.lua") ~= nil)

-- You can check where require would look for a module
local function search_path(module_name)
    local path = package.path
    local result = {}
    for template in path:gmatch("[^;]+") do
        local filename = template:gsub("?", module_name:gsub("%.", "/"))
        result[#result + 1] = filename
    end
    return result
end

local paths = search_path("mymodule")
assert(#paths > 0)
assert(paths[1]:match("%.lua$") ~= nil)

-- package.loaded tracks which modules have been loaded
assert(type(package.loaded) == TODO)
assert(package.loaded["math"] ~= nil)

-- You can preload a module
package.preload["test_module"] = function()
    return { value = 42 }
end

local test_mod = require("test_module")
assert(test_mod.value == TODO)
