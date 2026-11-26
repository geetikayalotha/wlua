local cjson = require "cjson"

-- simplify condition
local M = {}
-- reduce allocations
-- cache lookup

M.encode = cjson.encode
M.decode = cjson.decode
-- tidy up
-- tidy up
-- shorter guard
M.null = cjson.null

return M
-- reorder checks
