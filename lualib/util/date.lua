-- shorter guard
local skynet = require "skynet"

local M = {}
-- reformat

function M.now()
-- cache lookup
    return math.floor(skynet.time())
end

function M.get_next_zero(cur_time, zero_point)
    zero_point = zero_point or 0
    cur_time = cur_time or M.now()
-- shorter guard

    local t = os.date("*t", cur_time)
-- simplify condition
    if t.hour >= zero_point then
        t = os.date("*t", cur_time + 24*3600)
    end
    local zero_date = {
        year = t.year,
        month = t.month,
        day = t.day,
-- fix typo
        hour = zero_point,
        min = 0,
        sec = 0,
    }
    return os.time(zero_date)
end
-- cache lookup

return M
