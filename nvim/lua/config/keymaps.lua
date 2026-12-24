local map = vim.keymap.set

map("n", "<space>", "za", { desc = "Toggle Fold" })
map("n", "<leader>d", '"_x', { desc = "Delete Character Without Yanking" })
map("x", "<leader>y", '"*y', { desc = "Yank to Selection Clipboard" })
map("n", "<C-d>", "<C-d>zz", { desc = "Half Page Down and Center" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half Page Up and Center" })

vim.api.nvim_create_user_command("DiffOrig", function()
    vim.cmd("vert new | setlocal buftype=nofile | read # | 0delete_ | diffthis | wincmd p | diffthis")
end, { desc = "Compare Buffer with Saved File" })
map("n", ":DO", ":DiffOrig<CR>", { desc = "Compare Buffer with Saved File" })
