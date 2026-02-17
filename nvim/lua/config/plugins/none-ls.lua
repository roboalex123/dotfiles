-- ~/.config/nvim/lua/config/plugins/none-ls.lua
return {
  "nvimtools/none-ls.nvim",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvimtools/none-ls-extras.nvim", -- <- add this
  },
  config = function()
    local null_ls = require("null-ls")

    local sources = {
      -- use extras module for ESLint code actions
      require("none-ls.code_actions.eslint"),
      -- If you ever want diagnostics/formatting via extras instead:
      -- require("none-ls.diagnostics.eslint"),
      -- require("none-ls.formatting.eslint"),
    }

    null_ls.setup({
      sources = sources,
      on_attach = function(client, bufnr)
        local ok, km = pcall(require, "config.keymaps")
        if ok and km.lsp then km.lsp(bufnr) end
        -- Conform owns formatting
        if client.name == "null-ls" then
          client.server_capabilities.documentFormattingProvider = false
          client.server_capabilities.documentRangeFormattingProvider = false
        end
      end,
    })
  end,
}
