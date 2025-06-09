local M = {}

M.setup = function()
  vim.lsp.config('rust_analyzer', {
    settings = {
      ['rust-analyzer'] = {
        diagnostics = {
          enable = false;
        }
      }
    }
  })
  vim.lsp.enable('rust_analyzer')
end

return M

