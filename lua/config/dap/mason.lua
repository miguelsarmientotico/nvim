local M = {}

M.setup = function()
  require("mason-nvim-dap").setup({
    ensure_installed = {
      "python",
      "node2",
      "bash",
    },
    automatic_installation = false,
    handlers = nil,
  })
end

return M
