return {
  "rmagatti/auto-session",
  dependencies = {
    "nvim-telescope/telescope.nvim",
  },
  lazy = false,

  ---enables autocomplete for opts
  ---@module "auto-session"
  ---@type AutoSession.Config
  opts = {
    suppressed_dirs = { '~/', '~/Projects', '~/Downloads', '/' },
    auto_create = function ()
      local current_dir = vim.fn.getcwd()
      local config_files = {'.nvimconfig.yaml', '.nvimconfig.yml'}
      for _, filename in ipairs(config_files) do
        local full_path = current_dir .. '/' .. filename
        if vim.fn.filereadable(full_path) == 1 then
          return true
        end
      end
      return false
    end
  }
}
