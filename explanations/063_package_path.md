# Explanation for Exercise 63: package.path and Module Search

Lua uses package.path (for Lua modules) and package.cpath (for C modules) to find modules. The ? placeholder is replaced with the module name. package.loaded caches loaded modules. package.preload allows registering module loaders in advance.
