return {
  "Exafunction/codeium.vim",
  event = "BufEnter",
  config = function()
    -- We'll set our own keymaps; don't hijack <Tab>
    vim.g.codeium_disable_bindings = 1
    -- Optional: enable/disable filetypes
    -- vim.g.codeium_filetypes = { lua = true, markdown = false }
  end,
}
