local M = {}

local yaml = require("lyaml")

local stacks = {
  nvim = require("config.dap.stacks.nvim"),
  angular = require("config.dap.stacks.angular"),
}

M.setup = function()
  require("mason-nvim-dap").setup({
    ensure_installed = {
      "python",
      "bash",
      "lua",
    },
    automatic_installation = false,
    handlers = nil,
  })

  local dap = require("dap")
  local dapui = require("dapui")

  local root_dir = vim.fs.root(0, {'.nvimconfig.yaml', '.nvimconfig.yml'})
  local config_filename = ".nvimconfig.yaml"
  local project_config_path

  if root_dir then
    local yaml_file = vim.fs.joinpath(root_dir, ".nvimconfig.yaml")
    local yml_file = vim.fs.joinpath(root_dir, ".nvimconfig.yml")
    if vim.fn.filereadable(yaml_file) == 1 then
      project_config_path = root_dir .. "/" .. ".nvimconfig.yaml"
      config_filename = ".nvimconfig.yaml"
    elseif vim.fn.filereadable(yml_file) == 1 then
      project_config_path = root_dir .. "/" .. ".nvimconfig.yml"
      config_filename = ".nvimconfig.yml"
    end
  end

  local project_lsp_settings

  if project_config_path and vim.fn.filereadable(project_config_path) == 1 then
    local status, parsed_yaml = pcall(yaml.load, io.open(project_config_path):read("*a"))
    vim.notify("parsed yaml " .. tostring(parsed_yaml))
    vim.notify("status yaml " .. tostring(status))
    if status then
      project_lsp_settings = parsed_yaml
      vim.notify("Archivo de configuración " .. config_filename .. " cargado exitosamente.", vim.log.levels.INFO)
    else
      vim.notify("Error al cargar " .. project_config_path .. ": " .. parsed_yaml, vim.log.levels.ERROR)
      return
    end
  else
    vim.notify("No se encontró " .. config_filename .. " en la raíz del proyecto. Usando DAP por defecto o ninguno.", vim.log.levels.INFO)
    return
  end

  vim.notify("active_dap_servers" .. tostring(project_lsp_settings.active_dap_servers))

  if not project_lsp_settings or not project_lsp_settings.active_dap_servers then
    vim.notify("El archivo " .. config_filename .. " no tiene la estructura esperada (falta 'active_dap_servers').", vim.log.levels.WARN)
    return
  end

  for _, server_name in ipairs(project_lsp_settings.active_dap_servers) do
    if stacks[server_name] then
      stacks[server_name].setup()
      vim.notify("DAP " .. server_name .. " activado para el proyecto.", vim.log.levels.INFO)
    else
      -- Si un servidor está listado en .nvimconfig.yaml pero no tienes su configuración definida en Lua
      vim.notify("Servidor DAP '" .. server_name .. "' listado en la configuración pero no tiene una función de configuración definida.", vim.log.levels.WARN)
    end
  end

  vim.keymap.set('n', '<leader>db', require"dap".toggle_breakpoint, { noremap = true })
  vim.keymap.set('n', '<leader>dc', require"dap".continue, { noremap = true })
  vim.keymap.set('n', '<leader>do', require"dap".step_over, { noremap = true })
  vim.keymap.set('n', '<leader>di', require"dap".step_into, { noremap = true })
  vim.keymap.set('n', '<leader>dw', function()
    local widgets = require"dap.ui.widgets"
    widgets.hover()
  end)
  vim.keymap.set('n', '<leader>df', function()
    local widgets = require"dap.ui.widgets"
    widgets.centered_float(widgets.frames)
  end)

  dapui.setup()
  dap.listeners.after.event_initialized["dapui_config"] = function()
    dapui.open()
  end
  dap.listeners.before.event_terminated["dapui_config"] = function()
    dapui.close()
  end
  dap.listeners.before.event_exited["dapui_config"] = function()
    dapui.close()
  end

end

return M
