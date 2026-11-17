vim.api.nvim_create_autocmd("FileType", {
    pattern = "man",
    callback = function()
        vim.opt_local.spell = false
    end,
})

vim.api.nvim_create_autocmd("TermOpen", {
    pattern = "*",
    callback = function()
        vim.opt_local.spell = false
    end,
})

vim.api.nvim_create_autocmd({ "BufRead", "BufEnter" }, {
    callback = function()
        if not vim.bo.modifiable then
            vim.opt_local.spell = false
        end
    end,
})

vim.opt.colorcolumn = "80"

local colorcolumns = {
    lua = 121,
    rust = 101,
    javascript = 81,
    javascriptreact = 81,
    typescript = 81,
    typescriptreact = 81,
    html = 81,
    css = 81,
}

vim.api.nvim_create_autocmd("FileType", {
    callback = function(args)
        local column = colorcolumns[args.match]
        if column then
            vim.opt_local.colorcolumn = tostring(column)
        else
            vim.opt_local.colorcolumn = "80"
        end
    end,
})
