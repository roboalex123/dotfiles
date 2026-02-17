-- Formatting via external tools; falls back to LSP if none
return {
  "stevearc/conform.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    -- Try first formatter that exists; stop after first success
    formatters_by_ft = {
      lua        = { "stylua" },
      python     = { "ruff_format", "black" },
      javascript = { "prettier" },
      typescript = { "prettier" },
      json       = { "prettier" },
      jsonc      = { "prettier" },
      yaml       = { "prettier" },
      html       = { "prettier" },
      css        = { "prettier" },
      sh         = { "shfmt" },
      markdown   = { "prettier" },
      -- fallback to LSP if empty
    },
    format_on_save = function(bufnr)
      -- Disable for big files
      local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(bufnr))
      if ok and stats and stats.size > 512 * 1024 then return nil end
      return { lsp_fallback = true, timeout_ms = 2000 }
    end,
    notify_on_error = true,
  },
}
