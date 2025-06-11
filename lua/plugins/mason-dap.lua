return {
  "jay-babu/mason-nvim-dap.nvim",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "mfussenegger/nvim-dap",
    "nvim-neotest/nvim-nio",
    "rcarriga/nvim-dap-ui",
    "jbyuki/one-small-step-for-vimkind",
    "microsoft/vscode-js-debug",
    {
      "microsoft/vscode-chrome-debug",
      build = "npm install && npm run build",
    },
  },
  --event = "VeryLazy",
  event = { "BufReadPre", "BufNewFile" },
  main = "config.dap",
  config = true,
}

