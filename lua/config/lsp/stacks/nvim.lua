local M = {}

local common = require("config.lsp.common")

local function wait_until_clients_stopped(name, callback)
  local interval = 50 -- ms
  local max_attempts = 40 -- 2 segundos máximo. Considera aumentarlo si tu lua_ls REALMENTE tarda,
                          -- pero como te comenté, esto es un síntoma de un problema.
  local attempts = 0

  local function check()
    local active = vim.lsp.get_clients({ name = name })
    if #active == 0 then
      callback()
    elseif attempts < max_attempts then
      attempts = attempts + 1
      vim.defer_fn(check, interval)
    else
      vim.notify("Timeout esperando que los clientes LSP se detengan. No se pudo reiniciar lua_ls.", vim.log.levels.WARN)
    end
  end
  check()
end

M.setup = function()
  for _, client in pairs(vim.lsp.get_clients({ name = "lua_ls" })) do
    print("Deteniendo cliente lua_ls existente con ID: " .. client.id)
    vim.lsp.stop_client(client.id)
  end

  local config = {
    name = "lua_ls",
    cmd = { "lua-language-server" },
    on_attach = common.on_attach,
    capabilities = common.capabilities,
    settings = {
      Lua = {
        diagnostics = {
          globals = { 'vim' },
        },
        workspace = {
          library = vim.api.nvim_get_runtime_file("", true),
          checkThirdParty = false,
        },
        telemetry = {
          enable = false,
        },
      },
    },
  }

  wait_until_clients_stopped("lua_ls", function()
    vim.lsp.start(config)
    vim.notify("lua_ls reiniciado exitosamente", vim.log.levels.INFO)
  end)
end

M.reattach_buffers = function()
  local lua_ls_client = vim.lsp.get_clients({ name = "lua_ls" })[1]

  if not lua_ls_client then
    vim.notify("No hay un cliente 'lua_ls' activo para re-adjuntar buffers.", vim.log.levels.WARN)
    return
  end

  vim.defer_fn(function()
    local reattached_count = 0
    for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
      if vim.api.nvim_buf_is_loaded(bufnr)
        and vim.bo[bufnr].buftype == ""
        and vim.bo[bufnr].filetype == "lua"
        and not vim.lsp.buf_attach_client(bufnr, lua_ls_client.id) -- Solo si no está ya adjunto
      then
        vim.lsp.buf_attach_client(bufnr, lua_ls_client.id)
        reattached_count = reattached_count + 1
        print("Re-adjuntado buffer " .. bufnr .. " a lua_ls.")
      end
    end
    vim.notify("Buffers de Lua re-adjuntados: " .. reattached_count, vim.log.levels.INFO)
  end, 50) -- Un pequeño retraso para asegurar que el cliente esté estable
end

return M
