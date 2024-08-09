return {
  "williamboman/mason.nvim",
  dependencies = {
    "williamboman/mason-lspconfig.nvim",
  },
  config = function ()
    require("mason").setup()
    require("mason-lspconfig").setup({
      ensure_installed = {
          "lua_ls",        -- Para Lua
          "tsserver",      -- Para TypeScript/JavaScript
          "cssls",
          "css_variables",
          "cssmodules_ls",
          "html",
          "jdtls",
          "jsonls",
          "phpactor",
          "pylsp",
          "volar",
          "yamlls",
        },
    })
  end,
}
