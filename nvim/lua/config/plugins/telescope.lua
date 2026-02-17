return {
  "nvim-telescope/telescope.nvim",
  cmd = "Telescope",
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = function()
    local actions = require("telescope.actions")
    local function send_and_open(prompt_bufnr)
      actions.smart_send_to_qflist(prompt_bufnr)
      actions.open_qflist(prompt_bufnr)
    end

    return {
      defaults = {
        prompt_prefix = "   ",
        selection_caret = "❯ ",
        sorting_strategy = "ascending",
        layout_config = { prompt_position = "top", width = 0.95, height = 0.90 },
        mappings = {
          i = {
            ["<C-j>"] = actions.move_selection_next,
            ["<C-k>"] = actions.move_selection_previous,
            ["<C-q>"] = send_and_open,
          },
          n = {
            ["<C-j>"] = actions.move_selection_next,
            ["<C-k>"] = actions.move_selection_previous,
            ["<C-q>"] = send_and_open,
          },
        },
      },
      pickers = {
        find_files = { hidden = true },
      },
    }
  end,
  config = function(_, opts)
    require("telescope").setup(opts)
  end,
}
