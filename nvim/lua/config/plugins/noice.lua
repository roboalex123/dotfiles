return {
  "folke/noice.nvim",
  event = "VeryLazy",
  dependencies = {
    "MunifTanjim/nui.nvim",
    "rcarriga/nvim-notify",
  },
  opts = {
    lsp = {
      progress = { enabled = true },
      override = {
        ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
        ["vim.lsp.util.stylize_markdown"] = true,
        ["cmp.entry.get_documentation"] = true,
      },
    },
    presets = {
      command_palette = true,
      long_message_to_split = true,
      inc_rename = false,
      lsp_doc_border = true,
    },
    messages = { view_search = false },
  },
  config = function(_, opts)
    require("notify").setup({
      stages = "fade_in_slide_out",
      timeout = 3000,
      render = "wrapped-compact",
      background_colour = "#000000",
    })
    vim.notify = require("notify")
    require("noice").setup(opts)
  end,
}
