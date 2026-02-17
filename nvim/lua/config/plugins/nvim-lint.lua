return {
  "mfussenegger/nvim-lint",
  event = { "BufReadPost", "BufNewFile" },
  config = function()
    local lint = require("lint")
    lint.linters_by_ft = {
      python     = { "ruff" },     -- fast Python lints
      lua        = { "luacheck" }, -- optional; stylua handles format
      sh         = { "shellcheck" },
      javascript = { "eslint_d" }, -- if project has eslint
      typescript = { "eslint_d" },
      yaml       = { "yamllint" },
      markdown   = { "markdownlint" },
    }

    local function try_lint()
      -- Only run if a linter exists for this ft
      local ft = vim.bo.filetype
      if lint.linters_by_ft[ft] ~= nil then lint.try_lint() end
    end

    vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
      callback = try_lint,
    })
  end,
}
