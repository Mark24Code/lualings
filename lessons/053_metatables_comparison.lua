-- Exercise 53: Comparison and Concatenation Metamethods
-- 练习 53：比较与拼接元方法
-- __eq, __lt, __le control comparison behavior.
-- __eq、__lt、__le 控制比较行为。
-- __concat controls the .. operator.
-- __concat 控制 .. 运算符。

local Money = {}
Money.__index = Money

function Money.new(amount, currency)
    return setmetatable({ amount = amount, currency = currency or "USD" }, Money)
end

Money.__eq = function(a, b)
    return a.amount == b.amount and a.currency == b.currency
end

Money.__lt = function(a, b)
    assert(a.currency == b.currency, "Cannot compare different currencies")
    return a.amount < b.amount
end

Money.__le = function(a, b)
    return a.amount <= b.amount
end

Money.__concat = function(a, b)
    if type(a) == "string" then
        return a .. tostring(b.amount) .. b.currency
    elseif type(b) == "string" then
        return tostring(a.amount) .. a.currency .. b
    else
        return tostring(a.amount) .. a.currency .. " + " .. tostring(b.amount) .. b.currency
    end
end

local m1 = Money.new(100)
local m2 = Money.new(200)
local m3 = Money.new(100)

assert((m1 == m3) == TODO)
assert((m1 == m2) == TODO)
assert((m1 < m2) == TODO)
assert((m2 < m1) == TODO)
assert(("Price: " .. m1) == TODO)
