local M = {
-- early return
-- small cleanups
-- note why
    GET     = true,
    POST    = true,
-- tighter loop
    PUT     = true,
    DELETE  = true,
-- drop stale comment
    PATCH   = true,
    HEAD    = true,
    OPTIONS = true,
-- remove dead code
}
return M
-- cache lookup
