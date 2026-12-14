local M = {}

function M.on_attach(client, bufnr)
    local function buf_map(mode, lhs, rhs, opts)
        local options = {
            noremap = true,
            silent = true,
            buffer = bufnr,
        }

        options = vim.tbl_extend("force", options, opts or {})
        vim.keymap.set(mode, lhs, rhs, options)
    end

    -- Hover and navigation
    buf_map("n", "K", vim.lsp.buf.hover)
    buf_map("n", "<leader>gd", vim.lsp.buf.definition)
    buf_map("n", "<leader>gr", vim.lsp.buf.references)

    -- Code actions and formatting
    buf_map("n", "<leader>ca", vim.lsp.buf.code_action)
    buf_map("n", "<leader>gf", function()
        local opts = {
            bufnr = bufnr,
            formatting_options = {
                tabSize = vim.bo[bufnr].shiftwidth,
                insertSpaces = vim.bo[bufnr].expandtab,
            },
        }

        if vim.bo[bufnr].filetype == "python" then
            opts.filter = function(client)
                return client.name == "null-ls"
            end
        end

        vim.lsp.buf.format(opts)
    end, { desc = "LSP: Format Buffer" })
    buf_map("n", "<leader>oi", function()
        vim.lsp.buf.code_action({
            context = {
                only = { "source.organizeImports" },
            },
            apply = true,
        })
    end, { desc = "Organize imports" })

    -- Diagnostics
    buf_map("n", "<leader>e", vim.diagnostic.open_float)
    buf_map("n", "[d", function()
        vim.diagnostic.jump({ count = -1 })
    end)
    buf_map("n", "]d", function()
        vim.diagnostic.jump({ count = 1 })
    end)
end

return M
