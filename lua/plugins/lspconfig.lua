return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "folke/neodev.nvim",
  },
  config = function()
    local on_attach = function(_, bufnr)
      vim.bo[bufnr].omnifunc = 'v:lua.vim.lsp.omnifunc'
      local opts = {buffer = bufnr}
      vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
    end
    require("neodev").setup()
    require("lspconfig").lua_ls.setup({
      on_attach = on_attach,
      settings = {
        Lua = {
          telemetry = {enable = false},
          workspace = {checkThirdParty = false},
        },
      },
    })
    require'lspconfig'.tsserver.setup({})
    require'lspconfig'.cssls.setup({})
    require'lspconfig'.css_variables.setup({})
    require'lspconfig'.cssmodules_ls.setup({})
    require'lspconfig'.cssmodules_ls.setup({})
    require'lspconfig'.html.setup({})
    require'lspconfig'.jdtls.setup({})
    require'lspconfig'.jsonls.setup({})
    require'lspconfig'.phpactor.setup({})
    require'lspconfig'.pylsp.setup({})
    require'lspconfig'.volar.setup({})
    require'lspconfig'.yamlls.setup({})
  end
}
