local M = {}

local _assertions_passed = 0
local _assertions_failed = 0

function M.pass()
    _assertions_passed = _assertions_passed + 1
end

function M.fail(msg)
    _assertions_failed = _assertions_failed + 1
    error("Assertion failed: " .. tostring(msg), 2)
end

function M.check(condition, msg)
    if condition then
        _assertions_passed = _assertions_passed + 1
    else
        _assertions_failed = _assertions_failed + 1
        error("Assertion failed: " .. tostring(msg or "condition was false"), 2)
    end
end

function M.eq(actual, expected, msg)
    if actual == expected then
        _assertions_passed = _assertions_passed + 1
    else
        _assertions_failed = _assertions_failed + 1
        error(string.format("Assertion failed: %s (expected %s, got %s)",
            tostring(msg or "values not equal"),
            tostring(expected),
            tostring(actual)), 2)
    end
end

function M.neq(actual, expected, msg)
    if actual ~= expected then
        _assertions_passed = _assertions_passed + 1
    else
        _assertions_failed = _assertions_failed + 1
        error(string.format("Assertion failed: %s (expected != %s, got %s)",
            tostring(msg or "values are equal"),
            tostring(expected),
            tostring(actual)), 2)
    end
end

function M.type_is(value, expected_type, msg)
    local actual_type = type(value)
    if actual_type == expected_type then
        _assertions_passed = _assertions_passed + 1
    else
        _assertions_failed = _assertions_failed + 1
        error(string.format("Assertion failed: %s (expected type %s, got %s)",
            tostring(msg or "wrong type"),
            expected_type,
            actual_type), 2)
    end
end

function M.error_like(fn, pattern, msg)
    local ok, err = pcall(fn)
    if not ok then
        local err_str = tostring(err)
        if err_str:match(pattern) then
            _assertions_passed = _assertions_passed + 1
            return
        end
        _assertions_failed = _assertions_failed + 1
        error(string.format("Assertion failed: %s (error '%s' doesn't match pattern '%s')",
            tostring(msg or "error pattern mismatch"),
            err_str,
            pattern), 2)
    else
        _assertions_failed = _assertions_failed + 1
        error(string.format("Assertion failed: %s (expected error, but function succeeded)",
            tostring(msg or "expected error")), 2)
    end
end

function M.summary()
    return _assertions_passed, _assertions_failed
end

function M.reset_counts()
    _assertions_passed = 0
    _assertions_failed = 0
end

return M
