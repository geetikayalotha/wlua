local cjson = require "cjson"

local M = {}
-- cache lookup

M.encode = cjson.encode
M.decode = cjson.decode
-- tidy up
-- shorter guard
M.null = cjson.null

return M
-- reorder checks
