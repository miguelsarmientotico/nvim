local M = {}

local common = require("config.lsp.common")
local stacks = {
  nvim = require("config.lsp.stacks.nvim"),
  angular = require("config.lsp.stacks.angular"),
}
local enabled_servers = {
}
local all_possible_reattach = {
  nvim = true,
}
local all_possible_servers = {
  nvim = true,
  angular = true, -- Asumiendo que 'angular' es un LSP name reconocido por lspconfig o tu stack.
  -- Agrega aquí todos los LSPs que usas o podrías usar.
  -- No necesitas ponerlos en 'enabled_servers_on_startup' a menos que quieras que se carguen al inicio.
}
local temp = {
  "cssls",
  "css_variables",
  "cssmodules_ls",
  "tailwindcss",
  "html",
  "angularls",
  --"volar",
  "vtsls",
  "eslint",
  "ts_ls",
  "jdtls",
  "gradle_ls",
  "lemminx",
  "kotlin_language_server",
  "csharp_ls",
  "pylsp",
  "phpactor",
  --"apex_ls",
  "nginx_language_server",
  "docker_compose_language_service",
  "dockerls",
  "ansiblels",
  "yamlls",
  "jsonls",
}

M.setup = function()
  require("mason-lspconfig").setup({
    ensure_installed = {
      "angularls",
    },
    automatic_enable = {
      "lua_ls",
    },
  })
  vim.lsp.config('lua_ls', {
    on_attach = common.on_attach,
    capabilities = common.capabilities,
    settings = {
      Lua = {
        diagnostics = {
          -- Suprime advertencias sobre variables globales no definidas.
          -- ¡Es CRÍTICO para `vim`! Sin esto, lua_ls advertirá sobre `vim` como global desconocido.
          globals = {'vim'},
        },
        workspace = {
          -- Indíca a lua_ls dónde encontrar las librerías de Neovim.
          -- '@runtime/lua' es una ruta especial que lua_ls entiende para el runtime de Neovim.
          -- Si esto no funciona, puedes necesitar la ruta absoluta a tu directorio de runtime de Neovim.
          library = vim.api.nvim_get_runtime_file("", true), -- <--- Esto es lo más robusto!
          checkThirdParty = false, -- Opcional: para evitar que verifique dependencias de terceros si es lento
        },
        -- Puedes añadir más configuraciones aquí si es necesario
        telemetry = {
          enable = false,
        },
      },
    },
    autostart = true,
  })
  vim.api.nvim_create_user_command("LspInit", function(opts)
    local server_to_init = opts.args:lower()

    if not all_possible_servers[server_to_init] then
      print("Error: El servidor LSP '" .. server_to_init .. "' no es reconocido o no está listado en 'all_possible_servers'.")
      return
    end

    -- Verificar si el servidor ya está activo para el buffer actual
    local clients = vim.lsp.get_clients({ bufnr = 0 })
    for _, client in pairs(clients) do
      if client.name == server_to_init then
        print("El servidor LSP '" .. server_to_init .. "' ya está activo en este buffer.")
        return
      end
    end

    print("Inicializando servidor LSP: " .. server_to_init)

    if stacks[server_to_init] then
      stacks[server_to_init].setup()
    else
      print("Error: No se pudo configurar el servidor LSP '" .. server_to_init .. "'. ¿Está bien escrito o Mason lo tiene instalado?")
    end
  end, { nargs = 1, complete = function() return vim.tbl_keys(all_possible_servers) end }) -- Autocompletado

  vim.api.nvim_create_user_command("LspReattach", function(opts)
    local server_to_init = opts.args:lower()

    if not all_possible_reattach[server_to_init] then
      print("Error: El servidor LSP '" .. server_to_init .. "' no es reconocido o no está listado en 'all_possible_servers'.")
      return
    end

    print("Inicializando servidor LSP: " .. server_to_init)

    if stacks[server_to_init] then
      stacks[server_to_init].reattach_buffers()
    else
      print("Error: No se pudo configurar el servidor LSP '" .. server_to_init .. "'. ¿Está bien escrito o Mason lo tiene instalado?")
    end
  end, { nargs = 1, complete = function() return vim.tbl_keys(all_possible_reattach) end }) -- Autocompletado
end

return M
