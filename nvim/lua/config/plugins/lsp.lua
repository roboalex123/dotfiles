-- nvim-lspconfig + mason-lspconfig with handlers defined in setup()
return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "hrsh7th/cmp-nvim-lsp",
  },
  config = function()
    local lspconfig = require("lspconfig")

    -- capabilities (cmp)
    local capabilities = vim.lsp.protocol.make_client_capabilities()
    local ok_cmp, cmp_lsp = pcall(require, "cmp_nvim_lsp")
    if ok_cmp then
      capabilities = cmp_lsp.default_capabilities(capabilities)
    end

    -- buffer-local keymaps from your keymaps.lua
    local function on_attach(_, bufnr)
      local ok, km = pcall(require, "config.keymaps")
      if ok and km.lsp then km.lsp(bufnr) end
    end

    -- nicer diagnostics & borders
    vim.diagnostic.config({
      virtual_text = false,
      float = { border = "rounded" },
      severity_sort = true,
      update_in_insert = false,
    })
    local orig = vim.lsp.util.open_floating_preview
    function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
      opts = opts or {}; opts.border = opts.border or "rounded"
      return orig(contents, syntax, opts, ...)
    end

    -- Ensure mason is initialized (safe if also done elsewhere)
    require("mason").setup({ ui = { border = "rounded" } })

    -- One place for ensure_installed + handlers
    require("mason-lspconfig").setup({
      ensure_installed = {
        "lua_ls", "bashls", "jsonls", "yamlls", "marksman",
        "html", "cssls", "pyright", "ts_ls", "clangd", "rust_analyzer",
      },
      automatic_installation = true,
      handlers = {
        -- default handler for every server
        function(server)
          lspconfig[server].setup({
            capabilities = capabilities,
            on_attach = on_attach,
          })
        end,

        -- special cases
        ["lua_ls"] = function()
          lspconfig.lua_ls.setup({
            capabilities = capabilities,
            on_attach = on_attach,
            settings = {
              Lua = {
                diagnostics = { globals = { "vim" } },
                workspace   = { checkThirdParty = false },
                telemetry   = { enable = false },
              },
            },
          })
        end,
      },
    })
  end,
}
