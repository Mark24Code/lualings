# Explanation for Exercise 44: The require Function

require(modname) loads and runs the module file, returning whatever the module returns. The result is cached in package.loaded — subsequent require calls return the cached value. Standard libraries can be loaded with require('math'), etc.
