# Explanation for Exercise 04: Numbers

Lua 5.5 has two numeric subtypes: integer and float. `type()` returns `"number"` for both — it does not distinguish between them. Use `math.type()` to check the numeric subtype: it returns `"integer"` or `"float"`.

A literal like 42 is an integer, while 42.0 or 1e2 is a float. Division (/) always produces a float. Floor division (//) produces an integer by truncating toward negative infinity. Integer and float with the same value are equal (42 == 42.0) but have different numeric subtypes (`math.type(42)` is `"integer"`, `math.type(42.0)` is `"float"`).
