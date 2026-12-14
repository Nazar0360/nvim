return {
    "nvimtools/none-ls.nvim",
    dependencies = {
        "nvimtools/none-ls-extras.nvim",
    },
    config = function()
        local null_ls = require("null-ls")
        local h = require("null-ls.helpers")
        local methods = require("null-ls.methods")

        local ruff_format = h.make_builtin({
            name = "ruff_format",
            method = methods.internal.FORMATTING,
            filetypes = { "python" },
            generator_opts = {
                command = vim.fn.stdpath("data") .. "/mason/bin/ruff",
                args = {
                    "format",
                    "--line-length=79",
                    "-",
                },
                to_stdin = true,
            },
            factory = h.formatter_factory,
        })

        null_ls.setup({
            sources = {
                null_ls.builtins.formatting.stylua,
                null_ls.builtins.formatting.prettier,
                null_ls.builtins.formatting.clang_format,
                require("none-ls.formatting.beautysh"),
                -- require("none-ls.formatting.ruff"),
                ruff_format,
                -- null_ls.builtins.formatting.isort,
                --null_ls.builtins.diagnostics.eslint_d,
                -- require("none-ls.diagnostics.eslint_d"),
                --null_ls.builtins.completion.spell,
            },
        })
    end,
}

--[[
return {
  "jay-babu/mason-null-ls.nvim",
  dependencies = {
    "williamboman/mason.nvim",
    "jose-elias-alvarez/null-ls.nvim",
  },
  config = function()
    require("mason").setup()
    require("mason-null-ls").setup({
      ensure_installed = {
        "stylua",
        "prettier",
        "black",
        "isort",
        "eslint_d",
      },
      automatic_installation = true,
      automatic_setup = true,
    })
    require("null-ls").setup({})
  end,
}
]]
