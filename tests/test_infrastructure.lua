#!/usr/bin/env lua

-- Infrastructure tests for lua-lings
-- Tests: exercise discovery, execution, hints, explanations, progress, etc.

local script_path = arg[0]:match("^@(.*)") or arg[0]
local script_dir = script_path:match("^(.-)[^/\\]*$")
if script_dir == "" then script_dir = "./" end

-- Determine repo root (parent of tests/)
local repo_root = script_dir .. "../"
if not repo_root:match("/$") then repo_root = repo_root .. "/" end

package.path = repo_root .. "?.lua;" .. package.path
package.path = repo_root .. "lib/?.lua;" .. package.path

local runner = require("lib.runner")
local progress = require("lib.progress")

runner.set_root(repo_root)

local passed = 0
local failed = 0
local total = 0

local function test(name, fn)
    total = total + 1
    local ok, err = pcall(fn)
    if ok then
        passed = passed + 1
        print("  ✓ " .. name)
    else
        failed = failed + 1
        print("  ✗ " .. name)
        print("    Error: " .. tostring(err))
    end
end

local function assert_eq(actual, expected, msg)
    if actual ~= expected then
        error(string.format("%s: expected %s, got %s",
            msg or "assert_eq", tostring(expected), tostring(actual)), 2)
    end
end

local function assert_true(val, msg)
    if not val then
        error((msg or "assert_true") .. ": value was falsy", 2)
    end
end

print()
print("  lua-lings Infrastructure Tests")
print("  ══════════════════════════════")
print()

-- Test 1: Exercise discovery
test("discover_exercises finds all exercises", function()
    local exercises = runner.discover_exercises()
    assert_eq(#exercises, 100, "should find 100 exercises")
end)

test("exercises are sorted by number", function()
    local exercises = runner.discover_exercises()
    for i = 2, #exercises do
        assert_true(exercises[i].number > exercises[i-1].number,
            "exercises should be sorted")
    end
end)

test("exercise numbering starts at 1", function()
    local exercises = runner.discover_exercises()
    assert_eq(exercises[1].number, 1, "first exercise should be #1")
end)

test("exercise numbering ends at 100", function()
    local exercises = runner.discover_exercises()
    assert_eq(exercises[#exercises].number, 100, "last exercise should be #100")
end)

test("exercise has correct fields", function()
    local ex = runner.get_exercise(1)
    assert_true(ex ~= nil, "exercise 1 should exist")
    assert_eq(ex.number, 1)
    assert_eq(ex.slug, "values_and_types")
    assert_true(ex.filename ~= nil)
    assert_true(ex.path ~= nil)
end)

test("get_exercise returns nil for nonexistent exercise", function()
    local ex = runner.get_exercise(999)
    assert_eq(ex, nil)
end)

test("exercises directory contains .lua files", function()
    local dir = runner.get_exercises_dir()
    local p = io.popen('ls "' .. dir .. '"*.lua 2>/dev/null | wc -l')
    local count = tonumber(p:read("*a"))
    p:close()
    assert_eq(count, 100, "should have 100 exercise files")
end)

-- Test 2: Exercise execution
test("syntax check all exercise files", function()
    local exercises = runner.discover_exercises()
    for _, ex in ipairs(exercises) do
        local code = runner.read_file(ex.path)
        assert_true(code ~= nil, "could not read " .. ex.filename)
        local fn, err = load(code, "@" .. ex.path)
        assert_true(fn ~= nil, "syntax error in " .. ex.filename .. ": " .. tostring(err))
    end
end)

test("exercise files contain TODO markers", function()
    local exercises = runner.discover_exercises()
    for _, ex in ipairs(exercises) do
        local code = runner.read_file(ex.path)
        assert_true(code:find("TODO"), ex.filename .. " should contain TODO")
    end
end)

-- Test 3: Progress tracking
test("progress starts empty", function()
    progress.reset()
    local completed = progress.get_completed()
    assert_eq(next(completed), nil, "progress should be empty after reset")
end)

test("mark_complete records progress", function()
    progress.reset()
    progress.mark_complete(42)
    local completed = progress.get_completed()
    assert_true(completed[42], "exercise 42 should be marked complete")
end)

test("mark_complete is idempotent", function()
    progress.reset()
    progress.mark_complete(1)
    progress.mark_complete(1)
    local completed = progress.get_completed()
    assert_true(completed[1])
end)

test("get_count returns correct count", function()
    progress.reset()
    progress.mark_complete(1)
    progress.mark_complete(2)
    progress.mark_complete(3)
    assert_eq(progress.get_count(), 3)
end)

test("reset clears progress", function()
    progress.mark_complete(1)
    progress.mark_complete(2)
    progress.reset()
    assert_eq(progress.get_count(), 0)
end)

-- Test 4: Hint system
test("hints exist for exercise 1", function()
    local content = runner.read_file(repo_root .. "hints/001_values_and_types.md")
    assert_true(content ~= nil, "hint file should exist")
    assert_true(content:find("Hint 1"), "should contain Hint 1")
end)

test("hints exist for exercise 100", function()
    local content = runner.read_file(repo_root .. "hints/100_integration.md")
    assert_true(content ~= nil, "hint file should exist")
    assert_true(content:find("Hint"), "should contain hints")
end)

test("explanation exists for exercise 1", function()
    local content = runner.read_file(repo_root .. "explanations/001_values_and_types.md")
    assert_true(content ~= nil, "explanation file should exist")
    assert_true(content:find("type"), "should explain type()")
end)

test("all 100 exercises have hint files", function()
    local p = io.popen('ls "' .. repo_root .. 'hints/"*.md 2>/dev/null | wc -l')
    local count = tonumber(p:read("*a"))
    p:close()
    assert_eq(count, 100, "should have 100 hint files")
end)

test("all 100 exercises have explanation files", function()
    local p = io.popen('ls "' .. repo_root .. 'explanations/"*.md 2>/dev/null | wc -l')
    local count = tonumber(p:read("*a"))
    p:close()
    assert_eq(count, 100, "should have 100 explanation files")
end)

-- Test 5: Assertions library
test("assertions library works", function()
    local assertions = require("lib.assertions")
    assertions.reset_counts()
    assertions.eq(1, 1)
    assertions.neq(1, 2)
    assertions.check(true)
    assertions.type_is("hello", "string")
    local p, f = assertions.summary()
    assert_eq(p, 4)
    assert_eq(f, 0)
end)

test("assertions library catches failures", function()
    local assertions = require("lib.assertions")
    assertions.reset_counts()
    local ok, err = pcall(function()
        assertions.eq(1, 2)
    end)
    assert_true(not ok, "should have failed")
end)

-- Test 6: Runner commands
test("runner can read exercise files", function()
    local code = runner.read_file(repo_root .. "lessons/001_values_and_types.lua")
    assert_true(code ~= nil, "should read exercise file")
    assert_true(#code > 0, "file should not be empty")
end)

test("runner discovers all hint files", function()
    local exercises = runner.discover_exercises()
    for _, ex in ipairs(exercises) do
        local hint_path = runner.get_hints_dir() .. string.format("%03d", ex.number) .. "_" .. ex.slug .. ".md"
        local content = runner.read_file(hint_path)
        assert_true(content ~= nil, "hint missing for " .. ex.filename)
    end
end)

test("runner discovers all explanation files", function()
    local exercises = runner.discover_exercises()
    for _, ex in ipairs(exercises) do
        local expl_path = runner.get_explanations_dir() .. string.format("%03d", ex.number) .. "_" .. ex.slug .. ".md"
        local content = runner.read_file(expl_path)
        assert_true(content ~= nil, "explanation missing for " .. ex.filename)
    end
end)

-- Test 7: get_next_exercise
test("get_next_exercise returns first incomplete", function()
    progress.reset()
    local ex = runner.get_next_exercise()
    assert_true(ex ~= nil)
    assert_eq(ex.number, 1)
end)

test("get_next_exercise skips completed", function()
    progress.reset()
    for i = 1, 5 do
        progress.mark_complete(i)
    end
    local ex = runner.get_next_exercise()
    assert_true(ex ~= nil)
    assert_eq(ex.number, 6)
end)

test("get_next_exercise returns nil when all complete", function()
    progress.reset()
    for i = 1, 100 do
        progress.mark_complete(i)
    end
    local ex = runner.get_next_exercise()
    assert_eq(ex, nil)
end)

-- Test 8: File structure
test("README exists", function()
    local content = runner.read_file(repo_root .. "README.md")
    assert_true(content ~= nil, "README.md should exist")
    assert_true(content:find("lua%-lings"), "README should mention lua-lings")
end)

test("LICENSE exists", function()
    local content = runner.read_file(repo_root .. "LICENSE")
    assert_true(content ~= nil, "LICENSE should exist")
end)

test("run.lua exists", function()
    local content = runner.read_file(repo_root .. "run.lua")
    assert_true(content ~= nil, "run.lua should exist")
end)

test("lib directory has all modules", function()
    local modules = {"runner.lua", "progress.lua", "assertions.lua"}
    for _, mod in ipairs(modules) do
        local content = runner.read_file(repo_root .. "lib/" .. mod)
        assert_true(content ~= nil, "lib/" .. mod .. " should exist")
    end
end)

-- Test 9: Lua syntax of all hint/explanation files (just check they're readable)
test("all hint files are readable", function()
    local p = io.popen('ls "' .. repo_root .. 'hints/"*.md')
    for line in p:lines() do
        local content = runner.read_file(line)
        assert_true(content ~= nil, "could not read " .. line)
    end
    p:close()
end)

test("all explanation files are readable", function()
    local p = io.popen('ls "' .. repo_root .. 'explanations/"*.md')
    for line in p:lines() do
        local content = runner.read_file(line)
        assert_true(content ~= nil, "could not read " .. line)
    end
    p:close()
end)

-- Summary
print()
print("  ══════════════════════════════")
print(string.format("  Results: %d/%d passed", passed, total))
if failed > 0 then
    print(string.format("  %d FAILED", failed))
end
print("  ══════════════════════════════")
print()

-- Reset progress after tests
progress.reset()

os.exit(failed > 0 and 1 or 0)
