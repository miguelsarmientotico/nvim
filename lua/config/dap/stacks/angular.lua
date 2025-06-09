local M = {}

local dap = require("dap")

M.setup = function()
  require("dap-vscode-js").setup({
    -- node_path = "node", -- Path of node executable. Defaults to $NODE_PATH, and then "node"
    -- debugger_path = "(runtimedir)/site/pack/packer/opt/vscode-js-debug", -- Path to vscode-js-debug installation.
    -- debugger_cmd = { "js-debug-adapter" }, -- Command to use to launch the debug server. Takes precedence over `node_path` and `debugger_path`.
    -- adapters = { 'pwa-node', 'pwa-chrome', 'pwa-msedge', 'node-terminal', 'pwa-extensionHost' }, -- which adapters to register in nvim-dap
    adapters = { 'pwa-node', 'pwa-chrome' }, -- which adapters to register in nvim-dap
    -- log_file_path = "(stdpath cache)/dap_vscode_js.log" -- Path for file logging
    -- log_file_level = false -- Logging level for output to file. Set to false to disable file logging.
    -- log_console_level = vim.log.levels.ERROR -- Logging level for output to console. Set to false to disable console output.
  })

  for _, language in ipairs({ "typescript", "javascript" }) do
    dap.configurations[language] = {
      {
        type = "pwa-node",
        request = "launch",
        name = "Launch file",
        program = "${file}",
        cwd = "${workspaceFolder}",
      },
      {
        type = "pwa-node",
        request = "attach",
        name = "Attach",
        processId = require'dap.utils'.pick_process,
        cwd = "${workspaceFolder}",
      },
      {
        type = "pwa-chrome", -- Este es el adaptador que usará nvim-dap
        request = "launch", -- Puedes usar 'launch' para que nvim-dap intente lanzar el navegador por ti (ver nota abajo)
        name = "Lanzar UnGooGled Chromium",
        url = "http://localhost:4200", -- La URL de tu aplicación web (¡asegúrate de que tu servidor esté corriendo!)
        webRoot = "${workspaceFolder}/src", -- La raíz de tu código fuente para los source maps
        sourceMaps = true,
        protocol = "inspector",
        -- Muy IMPORTANTE: usa un directorio de datos de usuario separado para la depuración
        userDataDir = vim.fn.stdpath("cache") .. "/ungoogled_chromium_debug_profile",
        -- Opcional: si quieres especificar la ruta exacta de tu ejecutable de UnGooGled Chromium
        -- runtimeExecutable = "/usr/bin/ungoogled-chromium", -- Ajusta esta ruta si es diferente en tu sistema
      },
      {
        type = "pwa-chrome",
        request = "attach", -- Esta es la forma más confiable para UnGooGled Chromium
        name = "Adjuntar a UnGooGled Chromium (Puerto 9222)",
        port = 9222, -- El puerto de depuración remota
        url = "http://localhost:4200", -- Opcional: para filtrar pestañas si tienes varias
        webRoot = "${workspaceFolder}/src",
        sourceMaps = true,
      }
    }
  end
end

return M
