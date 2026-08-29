#!/usr/bin/env lua

local script_dir = arg[0]:match("^(.-)[^/\\]*$")
if script_dir == "" then script_dir = "./" end

package.path = script_dir .. "?.lua;" .. package.path
package.path = script_dir .. "lib/?.lua;" .. package.path

local runner = require("lib.runner")
local progress = require("lib.progress")

runner.set_root(script_dir)

local command = arg[1]

if command == nil or command == "" then
    local ex = runner.get_next_exercise()
    if ex then
        runner.run_exercise(ex.number)
    else
        print()
        print("  🎉 Congratulations! You have completed all exercises!")
        print()
        print("  Run 'lua run.lua list' to see your progress.")
        print()
    end
elseif command == "list" then
    runner.list_exercises()
elseif command == "hint" then
    local num = tonumber(arg[2])
    if not num then
        print("Usage: lua run.lua hint <exercise_number>")
        print("       lua run.lua hint <exercise_number> <hint_level>")
        return
    end
    local level = tonumber(arg[3])
    runner.show_hint(num, level)
elseif command == "explain" then
    local num = tonumber(arg[2])
    if not num then
        print("Usage: lua run.lua explain <exercise_number>")
        return
    end
    runner.show_explanation(num)
elseif command == "reset" then
    progress.reset()
    print()
    print("  Progress reset. All exercises marked as incomplete.")
    print()
elseif command:match("^%d+$") then
    local num = tonumber(command)
    runner.run_exercise(num)
else
    print("lua-lings: Interactive Lua Learning Exercises")
    print()
    print("Usage:")
    print("  lua run.lua              Run the next incomplete exercise")
    print("  lua run.lua <number>     Run a specific exercise")
    print("  lua run.lua list         List all exercises and progress")
    print("  lua run.lua hint <num>   Show hints for an exercise")
    print("  lua run.lua explain <num> Show explanation for an exercise")
    print("  lua run.lua reset        Reset all progress")
end
