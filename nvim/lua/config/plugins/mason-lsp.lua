-- Wire Mason to nvim-lspconfig for auto-setup lists
return {
  "williamboman/mason-lspconfig.nvim",
  dependencies = { "williamboman/mason.nvim" },
  opts = {
    ensure_installed = {
      -- core
      "lua_ls", "bashls", "jsonls", "yamlls",
      "marksman",         -- Markdown
      "html", "cssls",
      -- languages you likely touch; keep/remove as you like:
      "pyright",
      "ts_ls",            -- TypeScript/JavaScript (replaces tsserver)
      "clangd",           -- C/C++
      "gopls",
      "rust_analyzer",
    },
    automatic_installation = true,
  },
}
