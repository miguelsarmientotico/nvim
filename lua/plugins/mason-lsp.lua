return {
  "williamboman/mason-lspconfig.nvim",
  dependencies = {
    "williamboman/mason.nvim",
    "neovim/nvim-lspconfig",
    "hrsh7th/cmp-nvim-lsp",
    "nvim-lua/plenary.nvim",
  },
  event = "BufReadPost",
  main = "config.lsp",
  config = true,
}

