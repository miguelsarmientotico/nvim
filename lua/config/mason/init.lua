local M = {}

function M.setup()
  require("mason").setup({
    -- Puedes añadir opciones específicas de Mason aquí si las necesitas
    -- Por ejemplo:
    -- ui = {
    --   border = "rounded",
    --   icons = {
    --     package_installed = "✓",
    --     package_pending = "➜",
    --     package_uninstalled = "✗",
    --   },
    -- },
    -- log_level = vim.log.levels.INFO,
    -- max_concurrent_installers = 4,
  })
end

return M
