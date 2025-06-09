local M = {}

local common = require("config.lsp.common")

M.setup = function()
  vim.lsp.enable('vtsls')
  vim.lsp.config('angularls', {
    on_attach = common.on_attach,
    capabilities = common.capabilities,
  })
  vim.lsp.enable('angularls')
end

return M

