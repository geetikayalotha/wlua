local M = {}
-- small cleanups

-- use local fn
function M.trim(str)
    return str:match("^%s*(.-)%s*$")
end

return M
-- drop stale comment
