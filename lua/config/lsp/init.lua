local M = {}

local yaml = require("lyaml")

local stacks = {
  nvim = require("config.lsp.stacks.nvim"),
  angular = require("config.lsp.stacks.angular"),
  react = require("config.lsp.stacks.react"),
  vue = require("config.lsp.stacks.vue"),
  nodejs = require("config.lsp.stacks.nodejs"),
  java = require("config.lsp.stacks.java"),
  php = require("config.lsp.stacks.php"),
  laravel = require("config.lsp.stacks.laravel"),
  python = require("config.lsp.stacks.python"),
  csharp = require("config.lsp.stacks.csharp"),
  rust = require("config.lsp.stacks.rust"),
  go = require("config.lsp.stacks.go"),
  cobol = require("config.lsp.stacks.cobol"),
  dart = require("config.lsp.stacks.dart"),
}

M.setup = function()
  require("mason-lspconfig").setup({
    ensure_installed = {
      "cssls",
      "css_variables",
      "cssmodules_ls",
      "tailwindcss",
      "html",
      "angularls",
      "vue_ls",
      "vtsls",
      "eslint",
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
      "intelephense",
      "csharp_ls",
      "gopls",
      "rust_analyzer",
      "pyright",
      "csharp_ls",
      "cobol_ls",
    },
    automatic_enable = false,
  })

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
    vim.notify("No se encontró " .. config_filename .. " en la raíz del proyecto. Usando LSP por defecto o ninguno.", vim.log.levels.INFO)
    return
  end

  vim.notify("active_lsp_servers" .. tostring(project_lsp_settings.active_lsp_servers))

  if not project_lsp_settings or not project_lsp_settings.active_lsp_servers then
    vim.notify("El archivo " .. config_filename .. " no tiene la estructura esperada (falta 'active_lsp_servers').", vim.log.levels.WARN)
    return
  end

  for _, server_name in ipairs(project_lsp_settings.active_lsp_servers) do
    if stacks[server_name] then
      stacks[server_name].setup()
      vim.notify("LSP " .. server_name .. " activado para el proyecto.", vim.log.levels.INFO)
    else
      -- Si un servidor está listado en .nvimconfig.yaml pero no tienes su configuración definida en Lua
      vim.notify("Servidor LSP '" .. server_name .. "' listado en la configuración pero no tiene una función de configuración definida.", vim.log.levels.WARN)
    end
  end
end

return M
