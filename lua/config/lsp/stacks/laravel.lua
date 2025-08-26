local M = {}

local common = require("config.lsp.common")

M.setup = function()
  vim.lsp.config('intelephense', {
    on_attach = common.on_attach,
    capabilities = common.capabilities,
  })
  vim.lsp.config('vtsls', {
    on_attach = common.on_attach,
    capabilities = common.capabilities,
  })
  vim.lsp.enable({'intelephense','vtsls'})
end

return M

