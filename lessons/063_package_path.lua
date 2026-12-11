-- Exercise 63: package.path and Module Search
-- 练习 63：package.path 与模块搜索
-- Lua uses package.path to locate Lua modules.
-- Lua 使用 package.path 来定位 Lua 模块。
-- package.cpath is used for C modules.
-- package.cpath 用于 C 模块。

-- package.path is a template string with ? as the module name placeholder
-- package.path 是一个模板字符串，用 ? 作为模块名的占位符
assert(type(package.path) == TODO)
assert(package.path:find("%.lua") ~= nil)

-- You can check where require would look for a module
-- 你可以查看 require 会在哪里查找模块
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
-- package.loaded 记录哪些模块已被加载
assert(type(package.loaded) == TODO)
assert(package.loaded["math"] ~= nil)

-- You can preload a module
-- 你可以预加载一个模块
package.preload["test_module"] = function()
    return { value = 42 }
end

local test_mod = require("test_module")
assert(test_mod.value == TODO)
