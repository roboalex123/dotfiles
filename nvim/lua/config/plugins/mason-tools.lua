-- Ensure external formatters/linters are installed via Mason
return {
  "WhoIsSethDaniel/mason-tool-installer.nvim",
  dependencies = { "williamboman/mason.nvim" },
  event = "VeryLazy",
  opts = {
    ensure_installed = {
      -- formatters
      "stylua", "shfmt", "prettier", "black", "isort", "ruff", "ruff-lsp",
      -- linters
      "shellcheck", "yamllint", "markdownlint",
      -- js/ts
      "eslint_d",
    },
    auto_update = false,
    run_on_start = true,
  },
}
