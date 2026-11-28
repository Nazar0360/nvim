vim.diagnostic.config({
    virtual_text = {
        severity = { min = vim.diagnostic.severity.ERROR },
        spacing = 2,
        source = true,
    },
    signs = {
        severity = { min = vim.diagnostic.severity.WARN },
    },
    underline = {
        severity = { min = vim.diagnostic.severity.WARN },
    },
    update_in_insert = false,
})

local servers = {
    "lua_ls",
    "ts_ls",
    "html",
    "cssls",
    "cssmodules_ls",
    "ruff",
    "pyright",
    "texlab",
    "bashls",
}

return {
    {
        "williamboman/mason.nvim",
        config = function()
            require("mason").setup()
        end,
    },
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        dependencies = {
            "williamboman/mason.nvim",
        },
        opts = {
            ensure_installed = {
                "beautysh",
                "prettier",
            },
        },
    },
    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = {
            "williamboman/mason.nvim",
            "neovim/nvim-lspconfig",
        },
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = servers,
                automatic_enable = false,
            })
        end,
    },
    {
        "neovim/nvim-lspconfig",
        config = function()
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            -- Default capabilities for all servers
            for _, server in ipairs(servers) do
                vim.lsp.config(server, {
                    capabilities = capabilities,
                })
            end

            -- Ruff configuration
            vim.lsp.config("ruff", {
                capabilities = capabilities,
                init_options = {
                    settings = {
                        organizeImports = true,
                    },
                },
                on_attach = function(client)
                    client.server_capabilities.documentFormattingProvider = false
                    client.server_capabilities.documentRangeFormattingProvider = false
                end,
            })

            -- Pyright configuration
            vim.lsp.config("pyright", {
                capabilities = capabilities,
                settings = {
                    pyright = {
                        disableOrganizeImports = true,
                    },
                },
            })

            -- CSS Modules configuration
            vim.lsp.config("cssmodules_ls", {
                capabilities = capabilities,
                on_attach = function(client, bufnr)
                    client.server_capabilities.definitionProvider = false
                    -- your on_attach logic here
                end,
                init_options = {
                    camelCase = "dashes",
                },
                filetypes = {
                    "javascript",
                    "javascriptreact",
                    "typescript",
                    "typescriptreact",
                    "css",
                    "scss",
                    "sass",
                },
            })

            -- Enable servers after configuring them
            for _, server in ipairs(servers) do
                vim.lsp.enable(server)
            end
        end,
    },
}
