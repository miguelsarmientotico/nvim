local M = {}

local dap = require("dap")

M.setup = function()
  dap.configurations.lua = {
    {
      type = 'nlua',
      request = 'attach',
      name = "Attach to running Neovim instance",
    },
  }
  dap.adapters.nlua = function(callback, config)
    callback({ type = 'server', host = config.host or "127.0.0.1", port = config.port or 8086 })
  end

  --vim.keymap.set('n', '<leader>dl', function()
  --require"osv".launch({port = 8086})
  --end, { noremap = true })
  vim.keymap.set('n', '<leader>dl', function()
    require("osv").launch({ port = 8086 })
    vim.notify("Servidor OSV lanzado en puerto 8086", vim.log.levels.INFO)
  end, { noremap = true, desc = "Lanzar OSV" })

  vim.keymap.set('n', '<leader>da', function()
    require("dap").run({
      type = "nlua",
      request = "attach",
      name = "Attach to running Neovim instance",
      host = "127.0.0.1",
      port = 8086,
    })
    vim.notify("Intentando conectar al servidor OSV en 127.0.0.1:8086", vim.log.levels.INFO)
  end, { noremap = true, desc = "Attach to OSV" })

end

return M
