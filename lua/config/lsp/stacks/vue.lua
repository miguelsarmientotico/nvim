local M = {}

local common = require("config.lsp.common")

M.setup = function()
  local vue_language_server_path = vim.fn.stdpath('data') .. "/mason/packages/vue-language-server/node_modules/@vue/language-server"
  vim.notify(vue_language_server_path)
  local vue_plugin = {
    name = '@vue/typescript-plugin',
    location = vue_language_server_path,
    languages = { 'vue' },
    configNamespace = 'typescript',
  }
  local dockerls_config = {
    on_attach = common.on_attach,
    capabilities = common.capabilities,
  }
  local jsonls_config = {
    on_attach = common.on_attach,
    capabilities = common.capabilities,
  }
  local eslint_config = {
    on_attach = common.on_attach,
    capabilities = common.capabilities,
  }
  local html_config = {
    on_attach = common.on_attach,
    capabilities = common.capabilities,
  }
  local cssls_config = {
    on_attach = common.on_attach,
    capabilities = common.capabilities,
  }
  local css_variables_config = {
    on_attach = common.on_attach,
    capabilities = common.capabilities,
  }
  local cssmodules_ls_config = {
    on_attach = common.on_attach,
    capabilities = common.capabilities,
  }
  local tailwindcss_config = {
    on_attach = common.on_attach,
    capabilities = common.capabilities,
  }
  local vtsls_config = {
    on_attach = common.on_attach,
    capabilities = common.capabilities,
    settings = {
      vtsls = {
        tsserver = {
          globalPlugins = {
            vue_plugin,
          },
        },
      },
    },
    filetypes = { 'typescript', 'javascript', 'javascriptreact', 'typescriptreact', 'vue' },
  }

  local vue_ls_config = {
    on_attach = common.on_attach,
    capabilities = common.capabilities,
    on_init = function(client)
      client.handlers['tsserver/request'] = function(_, result, context)
        local clients = vim.lsp.get_clients({ bufnr = context.bufnr, name = 'vtsls' })
        if #clients == 0 then
          vim.notify('Could not find `vtsls` lsp client, `vue_ls` would not work without it.', vim.log.levels.ERROR)
          return
        end
        local ts_client = clients[1]

        local param = unpack(result)
        local id, command, payload = unpack(param)
        ts_client:exec_cmd({
          title = 'vue_request_forward', -- You can give title anything as it's used to represent a command in the UI, `:h Client:exec_cmd`
          command = 'typescript.tsserverRequest',
          arguments = {
            command,
            payload,
          },
        }, { bufnr = context.bufnr }, function(_, r)
            local response_data = { { id, r.body } }
            ---@diagnostic disable-next-line: param-type-mismatch
            client:notify('tsserver/response', response_data)
          end)
      end
    end,
  }
  -- nvim 0.11 or above
  vim.lsp.config('dockerls', dockerls_config)
  vim.lsp.config('jsonls', jsonls_config)
  vim.lsp.config('eslint', eslint_config)
  vim.lsp.config('html', html_config)
  vim.lsp.config('cssls', cssls_config)
  vim.lsp.config('css_variables', css_variables_config)
  vim.lsp.config('cssmodules_ls', cssmodules_ls_config)
  vim.lsp.config('tailwindcss', tailwindcss_config)
  vim.lsp.config('vtsls', vtsls_config)
  vim.lsp.config('vue_ls', vue_ls_config)
  vim.lsp.enable({'dockerls', 'jsonls', 'eslint', 'html', 'cssls', 'css_variables', 'cssmodules_ls', 'tailwindcss', 'vtsls', 'vue_ls'})
end

return M

