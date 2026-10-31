vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when copying (yanking) text',
    group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
    callback = function()
        vim.hl.hl_op()
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    desc = "Disables <C-l> for netrw to allow global mapping work instead",
    pattern = "netrw",
    callback = function()
        pcall(vim.api.nvim_buf_del_keymap, 0, "n", "<C-l>")
    end,
})


vim.api.nvim_create_autocmd("FileType", {
    -- use conform to format instead of lsp
    pattern = { "javascript", "typescript", "vue", "json", "javascriptreact", "typescriptreact" },
    callback = function()
        vim.keymap.set("n", "<leader>lf", function()
            require("conform").format({
                lsp_format = "never", -- prevents vue_ls formatting
            })
        end, { buffer = true })
    end,
})

vim.api.nvim_create_autocmd("TermOpen", {
    desc = "Hide line numbers in terminal buffers",
    group = vim.api.nvim_create_augroup("term-open", { clear = true }),
    callback = function()
        vim.opt_local.number = false
        vim.opt_local.relativenumber = false
    end,
})
