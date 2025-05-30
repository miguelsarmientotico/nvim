local M = {}

local common = require("config.lsp.common")

M.setup = function()

  vim.lsp.enable('angularls')

  -- Angular LSP
  vim.lsp.config('angularls', {
    on_attach = common.on_attach,
    capabilities = common.capabilities,
  })
end

return M

