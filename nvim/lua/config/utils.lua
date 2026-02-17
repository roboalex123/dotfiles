-- ~/.config/nvim/lua/config/utils.lua
local M = {}

-- Merge default opts with user opts (or a string desc)
local function build_opts(opts)
  if type(opts) == "string" then
    opts = { desc = opts }
  end
  return vim.tbl_extend("force", { noremap = true, silent = true }, opts or {})
end

-- Generic mapper
function M.map(mode, lhs, rhs, opts)
  vim.keymap.set(mode, lhs, rhs, build_opts(opts))
end

-- Buffer-local mapper
function M.bmap(bufnr, mode, lhs, rhs, opts)
  local o = build_opts(opts)
  o.buffer = bufnr
  vim.keymap.set(mode, lhs, rhs, o)
end

-- Expr mapper (useful for Codeium, etc.)
function M.map_expr(mode, lhs, rhs, opts)
  local o = build_opts(opts)
  o.expr = true
  vim.keymap.set(mode, lhs, rhs, o)
end

-- Convenience wrappers by mode
M.nmap = function(lhs, rhs, opts) M.map("n", lhs, rhs, opts) end
M.imap = function(lhs, rhs, opts) M.map("i", lhs, rhs, opts) end
M.vmap = function(lhs, rhs, opts) M.map("v", lhs, rhs, opts) end
M.xmap = function(lhs, rhs, opts) M.map("x", lhs, rhs, opts) end
M.smap = function(lhs, rhs, opts) M.map("s", lhs, rhs, opts) end
M.omap = function(lhs, rhs, opts) M.map("o", lhs, rhs, opts) end
M.tmap = function(lhs, rhs, opts) M.map("t", lhs, rhs, opts) end
M.cmap = function(lhs, rhs, opts) M.map("c", lhs, rhs, opts) end

-- Expr wrappers
M.nmap_expr = function(lhs, rhs, opts) M.map_expr("n", lhs, rhs, opts) end
M.imap_expr = function(lhs, rhs, opts) M.map_expr("i", lhs, rhs, opts) end
M.vmap_expr = function(lhs, rhs, opts) M.map_expr("v", lhs, rhs, opts) end

-- Delete mapping helper
function M.delmap(mode, lhs, opts)
  vim.keymap.del(mode, lhs, opts or {})
end

return M
