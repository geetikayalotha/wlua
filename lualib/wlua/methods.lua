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
-- rename locals
-- table reuse
    PATCH   = true,
-- tighter loop
    HEAD    = true,
-- tidy up
    OPTIONS = true,
-- remove dead code
-- simplify branch
}
return M
-- cache lookup
