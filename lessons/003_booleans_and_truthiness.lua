-- Exercise 03: Booleans and Truthiness
-- Lua has exactly two boolean values: true and false.
-- nil and false are "false"; everything else is "true".

-- TODO: Predict what each expression evaluates to.
-- Remember: 0 is truthy! Empty string "" is truthy!

assert(not false == TODO)
assert(not nil == TODO)
assert(not 0 == TODO)
assert(not "" == TODO)
assert(not "hello" == TODO)

-- Short-circuit evaluation with 'and' and 'or'
assert((true and "yes") == TODO)
assert((false and "yes") == TODO)
assert((nil or "default") == TODO)
assert((0 or "default") == TODO)
assert(("first" and "second") == TODO)
