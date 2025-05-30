return {
  "jay-babu/mason-nvim-dap.nvim",
  version = "v1.32.0",
  dependencies = {
    "mfussenegger/nvim-dap",
    "williamboman/mason.nvim",
  },
  config = function()
    require("mason-nvim-dap").setup({
      ensure_installed = {
        "python",
        "node2",
        "bash",
      },
      automatic_setup = true,
    })
        --[[
    require("mason-nvim-dap").setup_handlers({
      function(source_name)
        require("mason-nvim-dap.automatic_setup")(source_name)
      end,
    })
    require("mason-nvim-dap").setup_handlers = {
      python = function(source_name, opts)
        -- ejemplo: configurar nvim-dap-python u otra lógica
      end,
    }
        ]]--
  end,
}

