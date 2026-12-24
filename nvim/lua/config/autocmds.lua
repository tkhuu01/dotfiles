-- LazyVim already restores the last cursor position and checks changed files.
local group = vim.api.nvim_create_augroup("user_numbertoggle", { clear = true })
vim.api.nvim_create_autocmd({ "BufEnter", "FocusGained", "InsertLeave" }, {
    group = group,
    callback = function()
        if vim.bo.buftype == "" then
            vim.opt_local.relativenumber = true
        end
    end,
})
vim.api.nvim_create_autocmd({ "BufLeave", "FocusLost", "InsertEnter" }, {
    group = group,
    callback = function()
        if vim.bo.buftype == "" then
            vim.opt_local.relativenumber = false
        end
    end,
})
