local M = {}

M.on_attach = function(_, bufnr)
  vim.bo[bufnr].omnifunc = 'v:lua.vim.lsp.omnifunc'
  local map = function(mode, lhs, rhs)
    vim.keymap.set(mode, lhs, rhs, { buffer = bufnr })
  end
  vim.o.updatetime = 250
  vim.api.nvim_create_autocmd("CursorHold", {
    buffer = bufnr,
    callback = function()
      vim.diagnostic.open_float(nil, { focus = false })
    end,
  })

  -- sale informacion del dato que esta bajo el cursor
  map("n", "K", vim.lsp.buf.hover)
  -- va a la definicion del simbolo
  map("n", "gd", vim.lsp.buf.definition)
  -- va a todas las referencias del simbolo
  map("n", "gr", vim.lsp.buf.references)
  -- renombra el simbolo en todo el buffer
  map("n", "<leader>rn", vim.lsp.buf.rename)
  map("n", "<leader>fm", vim.lsp.buf.format)
  --vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float)
  --vim.keymap.set("n", "[d", vim.diagnostic.goto_prev)
  --vim.keymap.set("n", "]d", vim.diagnostic.goto_next)
end

M.capabilities = require("cmp_nvim_lsp").default_capabilities()

return M
