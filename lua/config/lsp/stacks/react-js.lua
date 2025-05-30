local M = {}

M.setup = function(common)
  local lspconfig = require("lspconfig")
  lspconfig.angularls.setup({
    on_attach = common.on_attach,
    capabilities = common.capabilities,
  })

  lspconfig.eslint.setup({
    on_attach = common.on_attach,
    capabilities = common.capabilities,
  })
end

return M

