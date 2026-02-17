-- Start screen (Alpha)
return {
  "goolord/alpha-nvim",
  event = "VimEnter",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local alpha             = require("alpha")
    local dash              = require("alpha.themes.dashboard")

    -- Header (customize anytime)
    --dash.section.header.val  = {
    --" ███╗   ██╗██╗   ██╗██╗███╗   ███╗",
    --" ████╗  ██║██║   ██║██║████╗ ████║",
    --" ██╔██╗ ██║██║   ██║██║██╔████╔██║",
    --" ██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║",
    --" ██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║",
    --" ╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝",
    --"            Neo·Vim Starter        ",
    --}

    dash.section.header.val = {
      "██████╗       ██╗   ██╗",
      "██╔══██╗      ╚██╗ ██╔╝",
      "██████╔╝       ╚████╔╝ ",
      "██╔══██╗        ╚██╔╝  ",
      "██║  ██║         ██║   ",
      "╚═╝  ╚═╝         ╚═╝   ",
      "      R V",
    }


    -- Buttons
    local b                  = dash.button
    dash.section.buttons.val = {
      b("n", "  New file", ":ene | startinsert<CR>"),
      b("f", "  Find file", ":Telescope find_files<CR>"),
      b("r", "  Recent files", ":Telescope oldfiles<CR>"),
      b("g", "󰱼  Live grep", ":Telescope live_grep<CR>"),
      b("e", "  Toggle tree", ":Neotree toggle reveal<CR>"),
      b("c", "  Edit config", ":e $HOME/.config/nvim/<CR>"),
      b("l", "󰒲  Lazy", ":Lazy<CR>"),
      b("q", "  Quit", ":qa<CR>"),
    }

    -- Footer (safe with or without lazy.nvim)
    local ok_lazy, lazy      = pcall(require, "lazy")
    local function footer()
      if ok_lazy and lazy and lazy.stats then
        local s = lazy.stats()
        return ("  %d/%d plugins   %.0f ms"):format(s.loaded or 0, s.count or 0, s.startuptime or 0)
      end
      return "  Ready"
    end
    dash.section.footer.val = footer()

    dash.opts.layout[1].val = 2
    alpha.setup(dash.opts)

    -- Refresh footer after lazy finishes
    if ok_lazy then
      vim.api.nvim_create_autocmd("User", {
        pattern = "LazyDone", -- emitted by lazy.nvim
        callback = function()
          dash.section.footer.val = footer()
          pcall(alpha.redraw)
        end,
      })
    end
  end,
}
