local M = {}

local PROGRESS_FILE = ".lua-lings-progress"

function M.get_progress_path()
    local info = debug.getinfo(1, "S")
    local script = info.source:match("^@(.*)")
    if script then
        local dir = script:match("(.*/)")
        if dir then
            local root = dir:match("(.*/)$"):match("(.*/)$")
            return root .. PROGRESS_FILE
        end
    end
    return PROGRESS_FILE
end

function M.get_completed()
    local path = M.get_progress_path()
    local completed = {}
    local f = io.open(path, "r")
    if f then
        for line in f:lines() do
            local num = tonumber(line)
            if num then
                completed[num] = true
            end
        end
        f:close()
    end
    return completed
end

function M.mark_complete(exercise_num)
    local completed = M.get_completed()
    if completed[exercise_num] then
        return
    end
    local path = M.get_progress_path()
    local f = io.open(path, "a")
    if f then
        f:write(exercise_num .. "\n")
        f:close()
    end
end

function M.reset()
    local path = M.get_progress_path()
    os.remove(path)
end

function M.get_count()
    local completed = M.get_completed()
    local count = 0
    for _ in pairs(completed) do
        count = count + 1
    end
    return count
end

return M
