return {
    {
        "ellisonleao/gruvbox.nvim",
        opts = {
            -- Gruvbox uses overrides; the previous on_colors/on_highlights callbacks
            -- belonged to another theme and were not applied.
            overrides = {
                Comment = { fg = "#7dcfff" },
                WinSeparator = { fg = "#83a598" },
                LineNrAbove = { fg = "#878787" },
                LineNr = { fg = "#D3D3D3" },
                LineNrBelow = { fg = "#878787" },
                DiagnosticUnnecessary = { fg = "#7dcfff", italic = true },
            },
        },
    },
    { "LazyVim/LazyVim", opts = { colorscheme = "gruvbox" } },
    {
        "nvim-lualine/lualine.nvim",
        opts = { options = { component_separators = "", section_separators = "" } },
    },
    {
        "rachartier/tiny-inline-diagnostic.nvim",
        event = "VeryLazy",
        priority = 1000,
        opts = {
            options = {
                add_messages = { display_count = true },
                multilines = { enabled = true, always_show = true },
                show_all_diags_on_cursorline = true,
            },
        },
        keys = {
            { "<leader>de", "<cmd>TinyInlineDiag enable<cr>", desc = "Enable Inline Diagnostics" },
            { "<leader>dd", "<cmd>TinyInlineDiag disable<cr>", desc = "Disable Inline Diagnostics" },
            { "<leader>dt", "<cmd>TinyInlineDiag toggle<cr>", desc = "Toggle Inline Diagnostics" },
            { "<leader>dc", "<cmd>TinyInlineDiag toggle_cursor_only<cr>", desc = "Toggle Cursor-only Diagnostics" },
        },
    },
    {
        "neovim/nvim-lspconfig",
        opts = { diagnostics = { virtual_text = false, virtual_lines = false } },
    },
}
