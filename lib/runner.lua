local M = {}

local progress = require("lib.progress")

M.REPO_ROOT = nil

function M.set_root(root)
    M.REPO_ROOT = root
end

function M.get_root()
    if M.REPO_ROOT then
        return M.REPO_ROOT
    end
    local info = debug.getinfo(1, "S")
    local script = info.source:match("^@(.*)")
    if script then
        local dir = script:match("(.*/)")
        if dir then
            return dir:match("(.*/)$"):match("(.*/)$"):match("(.*/)$")
        end
    end
    return "."
end

function M.get_exercises_dir()
    return M.get_root() .. "lessons/"
end

function M.get_hints_dir()
    return M.get_root() .. "hints/"
end

function M.get_explanations_dir()
    return M.get_root() .. "explanations/"
end

function M.discover_exercises()
    local dir = M.get_exercises_dir()
    local exercises = {}
    local files = {}
    local p = io.popen('ls -1 "' .. dir .. '" 2>/dev/null')
    if p then
        for line in p:lines() do
            if line:match("^%d+_.+%.lua$") then
                table.insert(files, line)
            end
        end
        p:close()
    end
    table.sort(files, function(a, b)
        local na = tonumber(a:match("^(%d+)"))
        local nb = tonumber(b:match("^(%d+)"))
        return na < nb
    end)
    for _, file in ipairs(files) do
        local num = tonumber(file:match("^(%d+)"))
        local slug = file:match("^%d+_(.+)%.lua$")
        table.insert(exercises, {
            number = num,
            slug = slug,
            filename = file,
            path = dir .. file,
        })
    end
    return exercises
end

function M.get_exercise(num)
    local exercises = M.discover_exercises()
    for _, ex in ipairs(exercises) do
        if ex.number == num then
            return ex
        end
    end
    return nil
end

function M.read_file(path)
    local f = io.open(path, "r")
    if not f then
        return nil
    end
    local content = f:read("*a")
    f:close()
    return content
end

function M.show_hint(exercise_num, hint_level)
    local hints_dir = M.get_hints_dir()
    local ex = M.get_exercise(exercise_num)
    if not ex then
        print("Exercise " .. exercise_num .. " not found.")
        return
    end
    local hint_file = hints_dir .. string.format("%03d", exercise_num) .. "_" .. ex.slug .. ".md"
    local content = M.read_file(hint_file)
    if not content then
        print("No hints available for exercise " .. exercise_num .. ".")
        return
    end
    local hints = {}
    local current_hint = {}
    local in_hint = false
    for line in content:gmatch("[^\n]+") do
        if line:match("^## Hint %d+") then
            if in_hint and #current_hint > 0 then
                table.insert(hints, table.concat(current_hint, "\n"))
            end
            current_hint = {}
            in_hint = true
        elseif in_hint then
            table.insert(current_hint, line)
        end
    end
    if in_hint and #current_hint > 0 then
        table.insert(hints, table.concat(current_hint, "\n"))
    end
    if #hints == 0 then
        print("No hints available for exercise " .. exercise_num .. ".")
        return
    end
    if hint_level then
        if hint_level > #hints then
            hint_level = #hints
        end
        for i = 1, hint_level do
            print("--- Hint " .. i .. " ---")
            print(hints[i])
            print()
        end
    else
        for i, hint in ipairs(hints) do
            print("--- Hint " .. i .. " ---")
            print(hint)
            print()
        end
    end
end

function M.show_explanation(exercise_num)
    local explanations_dir = M.get_explanations_dir()
    local ex = M.get_exercise(exercise_num)
    if not ex then
        print("Exercise " .. exercise_num .. " not found.")
        return
    end
    local expl_file = explanations_dir .. string.format("%03d", exercise_num) .. "_" .. ex.slug .. ".md"
    local content = M.read_file(expl_file)
    if not content then
        print("No explanation available for exercise " .. exercise_num .. ".")
        return
    end
    print(content)
end

function M.run_exercise(exercise_num)
    local ex = M.get_exercise(exercise_num)
    if not ex then
        print("Exercise " .. exercise_num .. " not found.")
        return false
    end
    print("═══════════════════════════════════════════════════════════════")
    print("  Exercise " .. string.format("%03d", ex.number) .. ": " .. ex.slug:gsub("_", " "))
    print("═══════════════════════════════════════════════════════════════")
    print()
    local code = M.read_file(ex.path)
    if not code then
        print("Error: Could not read exercise file.")
        return false
    end
    local loadfunc, err = load(code, "@" .. ex.path)
    if not loadfunc then
        print("Syntax error: " .. tostring(err))
        return false
    end
    local ok, run_err = pcall(loadfunc)
    if not ok then
        local msg = tostring(run_err)
        if msg:match("TODO") then
            print()
            print("  Status: NOT YET SOLVED")
            print("  The exercise contains TODO values that need to be filled in.")
            print()
            print("  Edit: " .. ex.path)
            print("  Hint: lua run.lua hint " .. string.format("%03d", ex.number))
            print()
            return false
        else
            print()
            print("  Runtime error: " .. msg)
            print()
            print("  Edit: " .. ex.path)
            print("  Hint: lua run.lua hint " .. string.format("%03d", ex.number))
            print()
            return false
        end
    end
    print()
    print("  ✓ Exercise " .. string.format("%03d", ex.number) .. " completed!")
    print()
    progress.mark_complete(ex.number)
    return true
end

function M.get_next_exercise()
    local exercises = M.discover_exercises()
    local completed = progress.get_completed()
    for _, ex in ipairs(exercises) do
        if not completed[ex.number] then
            return ex
        end
    end
    return nil
end

function M.list_exercises()
    local exercises = M.discover_exercises()
    local completed = progress.get_completed()
    print()
    print("  lua-lings: Lua Learning Exercises")
    print("  Target: Lua 5.5")
    print()
    print("  #   Status  Title")
    print("  ─── ─────── ──────────────────────────────────────────")
    for _, ex in ipairs(exercises) do
        local status = completed[ex.number] and "✓" or "○"
        local title = ex.slug:gsub("_", " ")
        print(string.format("  %03d  %s     %s", ex.number, status, title))
    end
    print()
    local total = #exercises
    local done = 0
    for _, ex in ipairs(exercises) do
        if completed[ex.number] then
            done = done + 1
        end
    end
    print("  Progress: " .. done .. "/" .. total .. " completed")
    print()
end

return M
