return {
  "williamboman/mason-lspconfig.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "gvvaughan/lyaml",
    "williamboman/mason.nvim",
    "neovim/nvim-lspconfig",
    "hrsh7th/cmp-nvim-lsp",
    "mfussenegger/nvim-jdtls",
  },
  --event = "VeryLazy",
  event = { "BufReadPre", "BufNewFile" },
  main = "config.lsp",
  config = true,
}
