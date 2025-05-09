return {
    "neovim/nvim-lspconfig",
    dependencies = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
        "folke/neodev.nvim",
    },
    config = function()
        local lspconfig = require('lspconfig');
        local on_attach = function(_, bufnr)
            vim.bo[bufnr].omnifunc = 'v:lua.vim.lsp.omnifunc'
            local opts = {buffer = bufnr}
            vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
        end

        local function configure_lsp(server_name)
            if lspconfig[server_name] then
                lspconfig[server_name].setup({
                    on_attach = on_attach,
                    capabilities = require('cmp_nvim_lsp').default_capabilities(), -- Si usas nvim-cmp
                })
                print("LSP activado: " .. server_name)
            else
                print("Error: LSP no encontrado -> " .. server_name)
            end
        end


        local angular = function ()

        end
        local vue = function ()

        end
        local react = function ()

        end
        local nest = function ()

        end
        local spring_boot = function ()

        end
        local fastapi = function ()

        end
        local laravel = function ()

        end
        local symfony = function ()

        end
        local net = function ()

        end
        local fiber = function ()

        end
        local rocket = function ()

        end
        local typescript = function ()

        end
        local javascript = function ()

        end
        local java = function ()

        end
        local python = function ()

        end
        local php = function ()

        end
        local csharp = function ()

        end
        local go = function ()

        end
        local rust = function ()

        end
        local switchConfiguration = {
            ["ANGULAR"] = angular,
            ["VUE"] = vue,
            ["REACT"] = react,
            ["NEST"] = nest,
            ["SPRING_BOOT"] = spring_boot,
            ["FASTAPI"] = fastapi,
            ["LARAVEL"] = laravel,
            ["SYMFONY"] = symfony,
            ["NET"] = net,
            ["FIBER"] = fiber,
            ["ROCKET"] = rocket,
            ["TYPESCRIPT"] = typescript,
            ["JAVASCRIPT"] = javascript,
            ["JAVA"] = java,
            ["PYTHON"] = python,
            ["PHP"] = php,
            ["CSHARP"] = csharp,
            ["GO"] = go,
            ["RUST"] = rust,
        }

        local function configure_tools(configuration)
            if switchConfiguration[configuration] then
                switchConfiguration[configuration]()
            else
                print("Opción no válida")
            end
        end

        vim.api.nvim_create_user_command(
            "LspActive",
            function(args)
                configure_tools(args.args)
            end,
            { nargs = 1 } -- Solo acepta un argumento (el nombre del servidor)
        )

        vim.api.nvim_create_user_command(
            "LspActive",
            function(args)
                configure_lsp(args.args)
            end,
            { nargs = 1 } -- Solo acepta un argumento (el nombre del servidor)
        )

        local project_type_cache = nil

        local function detect_project_type()
            if project_type_cache then
                return project_type_cache
            end

            local detected_type
            if vim.fn.filereadable("angular.json") == 1 then
                detected_type = "angular"
            elseif vim.fn.filereadable("package.json") == 1 then
                local package_json_content = vim.fn.readfile("package.json")
                for _, line in ipairs(package_json_content) do
                    if string.find(line, '"react"') or string.find(line, '"react-dom"') then
                        detected_type = "react"
                        break
                    elseif string.find(line, '"vue"') then
                        detected_type = "vue"
                        break
                    elseif string.find(line, '"@nestjs/core"') then
                        detected_type = "nestjs"
                        break
                    end
                end
                if not detected_type and vim.fn.filereadable("tsconfig.json") == 1 then
                    local tsconfig_content = vim.fn.readfile("tsconfig.json")
                    for _, line in ipairs(tsconfig_content) do
                        if string.find(line, '"angularCompilerOptions"') then
                            detected_type = "angular"
                            break
                        end
                    end
                    if not detected_type then
                        detected_type = "typescript"
                    end
                end
            elseif vim.fn.filereadable("pom.xml") == 1 then
                detected_type = "java"
            elseif vim.fn.filereadable("build.gradle") == 1 or vim.fn.filereadable("build.gradle.kts") == 1 then
                detected_type = "kotlin"
            elseif vim.fn.filereadable("requirements.txt") == 1 or vim.fn.filereadable("pyproject.toml") == 1 then
                detected_type = "python"
            elseif vim.fn.filereadable("composer.json") == 1 then
                detected_type = "laravel"
            elseif #vim.fn.glob("*.csproj") > 0 then
                detected_type = "csharp"
            elseif vim.fn.filereadable("terraform.tf") == 1 or vim.fn.filereadable("*.tf") then --terraform
                detected_type = "terraform"
            elseif vim.fn.filereadable("docker-compose.yml") == 1 or vim.fn.filereadable("docker-compose.yaml") == 1 or vim.fn.filereadable("Dockerfile") == 1 then --docker
                detected_type = "docker"
            elseif vim.fn.filereadable("ansible.cfg") == 1 or #vim.fn.glob("*.yml") > 0 or #vim.fn.glob("*.yaml") > 0 then --ansible
                detected_type = "ansible"
            elseif vim.fn.filereadable("nginx.conf") == 1 then --nginx
                detected_type = "nginx"
            end

            project_type_cache = detected_type
            return detected_type
        end

        --configure_lsp("docker_compose_language_service", {})
        --configure_lsp("dockerls", {})
        --configure_lsp("yamlls", {})
        local function setup_lsp_by_project_type()
            local project_type = detect_project_type()
            if project_type == "angular" then
                configure_lsp("angularls", {})
                configure_lsp("eslint", {})
                configure_lsp("cssls", {})
                configure_lsp("css_variables", {})
                configure_lsp("cssmodules_ls", {})
                configure_lsp("tailwindcss", {})
                configure_lsp("jsonls", {})
            elseif project_type == "react" or project_type == "typescript" or project_type == "nestjs" then
                configure_lsp("ts_ls", {})
                configure_lsp("eslint", {})
                configure_lsp("html", {})
                configure_lsp("cssls", {})
                configure_lsp("css_variables", {})
                configure_lsp("cssmodules_ls", {})
                configure_lsp("tailwindcss", {})
                configure_lsp("jsonls", {})
            elseif project_type == "vue" then
                configure_lsp("volar", {})
                configure_lsp("eslint", {})
                configure_lsp("html", {})
                configure_lsp("cssls", {})
                configure_lsp("css_variables", {})
                configure_lsp("cssmodules_ls", {})
                configure_lsp("tailwindcss", {})
                configure_lsp("jsonls", {})
            elseif project_type == "java" then
                configure_lsp("jdtls", {})
                configure_lsp("gradle_ls", {})
                configure_lsp("lemminx", {})
            elseif project_type == "kotlin" then
                configure_lsp("kotlin_language_server", {})
                configure_lsp("gradle_ls", {})
                configure_lsp("lemminx", {})
            elseif project_type == "python" then
                configure_lsp("pylsp", {})
            elseif project_type == "laravel" then
                configure_lsp("phpactor", {})
            elseif project_type == "csharp" then
                configure_lsp("csharp_ls", {})
            elseif project_type == "terraform" then
                configure_lsp("terraform_lsp", {})
            elseif project_type == "docker" then
                configure_lsp("dockerls", {})
                configure_lsp("docker_compose_language_service", {})
            elseif project_type == "ansible" then
                configure_lsp("ansiblels", {})
            elseif project_type == "nginx" then
                configure_lsp("nginx_language_server", {})
            end
        end

        vim.api.nvim_create_autocmd({"BufReadPost", "BufNewFile", "DirChanged"}, {
            callback = setup_lsp_by_project_type
        })
    end

}

