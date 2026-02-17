-- Fancy statusline with Codeium + Noice indicators
return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    -- Codeium status (from codeium.vim)
    local function codeium()
      local ok, s = pcall(vim.fn["codeium#GetStatusString"])
      if not ok then return "" end
      if s == "" then return "" end
      -- Typical values: "ON", "OFF", "…", "⌛"
      return "󰚩 " .. s
    end

    -- Noice status chunks (guarded)
    local noice_mode = {
      function() return require("noice").api.status.mode.get() end,
      cond = function()
        local ok, api = pcall(require, "noice")
        return ok and require("noice").api.status.mode.has()
      end,
    }
    local noice_cmd = {
      function() return require("noice").api.status.command.get() end,
      cond = function()
        local ok, api = pcall(require, "noice")
        return ok and require("noice").api.status.command.has()
      end,
    }
    local noice_progress = {
      function() return require("noice").api.status.search.get() end,
      cond = function()
        local ok, api = pcall(require, "noice")
        return ok and require("noice").api.status.search.has()
      end,
    }

    require("lualine").setup({
      options = {
        theme                = "tokyodark",
        globalstatus         = true,
        component_separators = { left = "│", right = "│" },
        section_separators   = { left = "", right = "" },
        disabled_filetypes   = { statusline = { "alpha" } },
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", { "diagnostics", sources = { "nvim_diagnostic" } } },
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { codeium, noice_mode, noice_cmd, noice_progress, "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
      extensions = { "neo-tree", "quickfix", "fugitive" },
    })
  end,
}
