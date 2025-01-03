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
                --  backend
                "jdtls",
                "gradle_ls",
                "lemminx",
                "kotlin_language_server",
                "csharp_ls",
                "pylsp",
                "phpactor",
                "apex_ls",
                "gopls",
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
    end,
}
