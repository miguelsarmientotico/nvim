return {
    "williamboman/mason.nvim",
    dependencies = {
        "williamboman/mason-lspconfig.nvim",
    },
    config = function ()
        require("mason").setup()
        require("mason-lspconfig").setup({
            ensure_installed = {
                "lua_ls",
                --  frontend
                "cssls",
                "css_variables",
                "cssmodules_ls",
                "tailwindcss",
                "html",
                "angularls",
                "volar",
                "vtsls",
                "eslint",
                "ts_ls",
                --  backend
                "jdtls",
                "gradle_ls",
                "lemminx",
                "kotlin_language_server",
                "csharp_ls",
                "pylsp",
                "phpactor",
                "apex_ls",
                --  servidores
                "terraform_lsp",
                "nginx_language_server",
                "docker_compose_language_service",
                "dockerls",
                "ansiblels",
                --  tools
                "yamlls",
                "jsonls",
            },
        })
        require("mason-lspconfig").setup()
        require("mason-lspconfig").setup_handlers({
				function(server_name)
					--if server_name == "tsserver" then
						--server_name = "ts_ls"
					--end
					local capabilities = require("cmp_nvim_lsp").default_capabilities()
					require("lspconfig")[server_name].setup({

						capabilities = capabilities,
					})
				end,
			})
    end,
}
