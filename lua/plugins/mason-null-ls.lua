return {
  "jay-babu/mason-null-ls.nvim",
  version = "v1.32.0",
  dependencies = {
    "nvimtools/none-ls.nvim",
    "williamboman/mason.nvim",
  },
  config = function()
    local null_ls = require("null-ls")

    require("mason-null-ls").setup({
      ensure_installed = {
        "prettier",
        "stylua",
        "black",
        "eslint_d",
        "shfmt",
      },
      automatic_setup = true,
    })

    null_ls.setup({
      sources = {
        -- Puedes añadir fuentes específicas aquí si no usas `automatic_setup = true`
      },
    })
  end,
}

