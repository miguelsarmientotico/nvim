local M = {}

local common = require("config.lsp.common")

M.setup = function()
  vim.lsp.config('lua_ls', {
    on_attach = common.on_attach,
    capabilities = common.capabilities,
    settings = {
      Lua = {
        diagnostics = {
          globals = {'vim'},
        },
        workspace = {
          --library = vim.api.nvim_get_runtime_file("", true),
          checkThirdParty = false,
        },
        telemetry = {
          enable = false,
        },
      },
    },
    autostart = true,
  })
  vim.lsp.enable('lua_ls')
end

return M
