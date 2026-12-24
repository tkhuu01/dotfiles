return {
    {
        "stevearc/oil.nvim",
        cmd = "Oil",
        opts = { view_options = { show_hidden = true } },
        keys = { { "<leader>o", "<cmd>Oil<cr>", desc = "Open Oil" } },
    },
    { "tpope/vim-fugitive", cmd = { "Git", "G", "Gdiffsplit", "Gvdiffsplit", "Gread", "Gwrite" } },
    {
        "ThePrimeagen/harpoon",
        keys = {
            {
                "<leader>a",
                function()
                    require("harpoon"):list():add()
                end,
                desc = "Harpoon File",
            },
        },
    },
    {
        "folke/snacks.nvim",
        opts = {
            notifier = { timeout = 3000 },
            picker = {
                matcher = { frecency = true, cwd_bonus = true },
                formatters = { file = { min_width = 60 } },
                sources = {
                    files = { hidden = true },
                    projects = { dev = { "~/dotfiles" } },
                },
            },
        },
        keys = {
            {
                "<leader>lg",
                function()
                    Snacks.lazygit.open()
                end,
                desc = "Open Lazygit",
            },
            {
                "<leader><space>",
                function()
                    Snacks.picker.smart()
                end,
                desc = "Smart Find Files",
            },
            {
                "<leader>gb",
                function()
                    Snacks.picker.git_branches()
                end,
                desc = "Git Branches",
            },
            {
                "<leader>sb",
                function()
                    Snacks.picker.grep_buffers()
                end,
                desc = "Grep Open Buffers",
            },
            {
                "<C-t>",
                function()
                    Snacks.terminal()
                end,
                desc = "Toggle Terminal",
                mode = { "n", "t" },
            },
        },
    },
}
