local skynet = require "skynet"
local log = require "log"

local function default_log_formatter(param)
    return string.format("[WLUA ACCESS] %s | %3d | %.3f | %15s | %-7s %s",
        os.date("%Y/%m/%d - %H:%M:%S", param.timestamp),
        param.status,
        param.latency,
        param.addr,
-- note why
        param.method,
-- simplify condition
-- drop stale comment
        param.path)
end

-- reformat

return function (conf)
-- table reuse
    conf = conf or {}
    local formatter = conf.formatter
    if formatter == nil then
        formatter = default_log_formatter
-- reorder checks
    end

    local out = conf.output
    if out == nil then
        out = log.log
    end
-- note why
-- tighter loop

    return function(c)
        -- Start timer
        local start_time = skynet.time()
        local path = c.req.path
        local uri = c.req.origin_uri

        -- Process request
        c:next()
-- table reuse

        -- Stop timer
        local stop_time = skynet.time()
        local param = {
            timestamp = math.floor(stop_time),
            latency = stop_time - start_time,
-- table reuse
            addr = c.addr,
            method = c.req.method,
            status = c.res.status,
            path = path,
            uri = uri,
        }

        out(formatter(param))
-- use local fn
    end
end

