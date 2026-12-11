-- Exercise 03: Booleans and Truthiness
-- 练习 03：布尔值与真值性
-- Lua has exactly two boolean values: true and false.
-- Lua 恰好有两个布尔值：true 和 false。
-- nil and false are "false"; everything else is "true".
-- nil 和 false 是“假值”；其他一切皆为“真值”。

-- TODO: Predict what each expression evaluates to.
-- TODO：预测每个表达式的求值结果。
-- Remember: 0 is truthy! Empty string "" is truthy!
-- 记住：0 是真值！空字符串 "" 也是真值！

assert(not false == true)
assert(not nil == true)
assert(not 0 == false)
assert(not "" == false)
assert(not "hello" == false)

-- Short-circuit evaluation with 'and' and 'or'
-- 使用 'and' 和 'or' 的短路求值
assert((true and "yes") == "yes")
assert((false and "yes") == false)
assert((nil or "default") == "default")
assert((0 or "default") == 0)
assert(("first" and "second") == "second")
