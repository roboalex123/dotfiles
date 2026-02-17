local k = require("config.utils")

-- Basics
k.nmap("<leader>w", "<cmd>w<cr>", "Save")
k.nmap("<leader>qq", "<cmd>qa!<cr>", "Quit all")
k.nmap("<leader>wq", "<cmd>wq<cr>", "Save and Quit")
k.nmap("<leader>h", "<cmd>nohlsearch<cr>", "Clear highlights")

-- Quick normal mode
k.imap("ii", "<ESC>", "Quick exit insert")
k.vmap("ii", "<ESC>", "Quick exit visual")

-- Window nav
k.nmap("<C-h>", "<C-w>h", "Window left")
k.nmap("<C-j>", "<C-w>j", "Window down")
k.nmap("<C-k>", "<C-w>k", "Window up")
k.nmap("<C-l>", "<C-w>l", "Window right")

-- Buffer nav
k.nmap("<M-]>", "<cmd>bnext<cr>", "Next buffer")
k.nmap("<M-[>", "<cmd>bprevious<cr>", "Prev buffer")
k.nmap("<leader>bd", "<cmd>bdelete<cr>", "Delete buffer")

-- Neo-tree (folder navigation)
-- Uses :Neotree cmd so plugin loads on demand (it declared cmd = "Neotree")
k.nmap("<leader>e", "<cmd>Neotree toggle reveal<cr>", "Toggle file tree")
k.nmap("<leader>E", "<cmd>Neotree focus<cr>", "Focus file tree")

-- Telescope (fuzzy finders) - plugin loads via :Telescope
k.nmap("<leader>p", "<cmd>Telescope find_files<cr>", "Find files")
k.nmap("<leader>/", "<cmd>Telescope live_grep<cr>", "Live grep")
k.nmap("<leader>fb", "<cmd>Telescope buffers<cr>", "Buffers")
k.nmap("<leader>fh", "<cmd>Telescope help_tags<cr>", "Help tags")
k.nmap("<leader>fo", "<cmd>Telescope oldfiles<cr>", "Recent files")

-- Diagnostic navigation
k.nmap("[d", "<cmd>lua vim.diagnostic.goto_prev()<cr>", "Prev diagnostic")
k.nmap("]d", "<cmd>lua vim.diagnostic.goto_next()<cr>", "Next diagnostic")
k.nmap("gl", "<cmd>lua vim.diagnostic.open_float()<cr>", "Line diagnostics")

-- LSP navigation
k.nmap("<leader>ld", "<cmd>lua vim.lsp.buf.definition()<cr>", "Definition")
k.nmap("<leader>li", "<cmd>lua vim.lsp.buf.implementation()<cr>", "Implementation")
k.nmap("<leader>lr", "<cmd>lua vim.lsp.buf.rename()<cr>", "Rename")
k.nmap("<leader>lh", "<cmd>lua vim.lsp.buf.hover()<cr>", "Hover")

-- Noice (message history / last message)
k.nmap("<leader>sn", "<cmd>Noice history<cr>", "Noice history")
k.nmap("<leader>sl", "<cmd>Noice last<cr>", "Noice last")

-- Codeium (global toggles/commands)
k.nmap("<leader>ai", "<cmd>Codeium Toggle<cr>", "Codeium toggle")
k.imap_expr("\\\\", function() return vim.fn["codeium#Accept"]() end, "Codeium accept suggestion")
k.imap_expr("[[", function() return vim.fn["codeium#CycleCompletions"](-1) end, "Codeium previous suggestion")
k.imap_expr("]]", function() return vim.fn["codeium#CycleCompletions"](1) end, "Codeium next suggestion")
k.imap_expr("<C-x>", function() return vim.fn["codeium#Clear"]() end, "Codeium clear suggestion")

-- Replace your current <leader>lfmt mapping with this:
vim.keymap.set({ "n", "v" }, "<leader>lfmt", function()
  local ok, conform = pcall(require, "conform")
  if ok then
    conform.format({ lsp_fallback = true, async = true })
  else
    vim.lsp.buf.format({ async = true })
  end
end, { noremap = true, silent = true, desc = "Format buffer/selection" })
