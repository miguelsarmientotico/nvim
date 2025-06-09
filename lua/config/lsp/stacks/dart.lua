local M = {}

local common = require("config.lsp.common")

M.setup = function()
  --vim.lsp.enable('dartls')
  --vim.lsp.config('dartls', {
  --on_attach = common.on_attach,
  --capabilities = common.capabilities,
  --})
  require('lspconfig').dartls.setup({
    on_attach = common.on_attach, -- Aquí es donde tus mapeos y el auto-formato se adjuntarán
    capabilities = common.capabilities,

    settings = {
      dart = {
        lineLength = 80, -- O 120, lo que prefieras. Dart default es 80.
        -- Puedes añadir más configuraciones de dartls aquí si las necesitas
      },
    },

    -- Opcional: Si dartls no se encuentra, puedes especificar la ruta completa.
    -- Usualmente no es necesario si 'dart' o 'flutter' están en tu PATH.
    -- cmd = { os.getenv("HOME") .. "/path/to/your/flutter/bin/dart", "--lsp" },
  })
  --require('lspconfig').dartls.setup({
  --on_attach = common.on_attach,
  --capabilities = common.capabilities,
  --settings = {
  --dart = {
  --lineLength = 80,
  --},
  --},
  -- ... otras opciones específicas de dartls en lspconfig
  --})
end

return M

