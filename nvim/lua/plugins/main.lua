require("lazy").setup({
    spec = {
        { "nvim-lua/plenary.nvim" },

        --{
        --    "folke/tokyonight.nvim",
        --    lazy = false,
        --    priority = 1000,
        --    styles = {
        --        sidebars = "transparent",
        --        floats = "transparent",
        --    },
        --    opts = {
        --        on_colors = function(colors)
        --            colors.comment = "#7dcfff"
        --        end,
        --        on_highlights = function(hl, colors)
        --            hl.WinSeparator = { fg = colors.blue }
        --            hl.LineNrAbove = { fg = "#878787" }
        --            hl.LineNr = { fg = "#D3D3D3" }
        --            hl.LineNrBelow = { fg = "#878787" }
        --            hl.DiagnosticUnnecessary = { fg = colors.comment, italic = true }
        --        end,
        --    },
        --    config = function(_, opts)
        --        require("tokyonight").setup(opts)
        --        vim.cmd.colorscheme("tokyonight-night")
        --    end,
        --},
        {
            "ellisonleao/gruvbox.nvim",
            priority = 1000,
            opts = {
                on_colors = function(colors)
                    colors.comment = "#7dcfff"
                end,
                on_highlights = function(hl, colors)
                    hl.WinSeparator = { fg = colors.blue }
                    hl.LineNrAbove = { fg = "#878787" }
                    hl.LineNr = { fg = "#D3D3D3" }
                    hl.LineNrBelow = { fg = "#878787" }
                    hl.DiagnosticUnnecessary = { fg = colors.comment, italic = true }
                end,
            },
            config = function(_, opts)
                require("gruvbox").setup(opts)
                vim.o.background = "dark"
                vim.cmd.colorscheme("gruvbox")
            end
        },
        { "folke/trouble.nvim" },
        {
            "iamcco/markdown-preview.nvim",
            cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
            build = "cd app && npm install",
            init = function()
                vim.g.mkdp_filetypes = { "markdown" }
            end,
            ft = { "markdown" },
        },
        { "kyazdani42/nvim-web-devicons" },
        {
            "mason-org/mason-lspconfig.nvim",
            opts = {
                ensure_installed = { "pyrefly", "ts_ls", "clangd", "lua_ls" }
            },
            dependencies = {
                { "mason-org/mason.nvim", opts = {} },
                "neovim/nvim-lspconfig",
            },
        },
        {
            "nvim-lualine/lualine.nvim",
            opts = {
                options = {
                    component_separators = "",
                    section_separators = "",
                }
            }
        },
        {
            "nvim-treesitter/nvim-treesitter",
            branch = "main",
            lazy = false,
            build = ":TSUpdate",
            config = function()
                local ts = require("nvim-treesitter")
                vim.api.nvim_create_autocmd("FileType", {
                    callback = function(args)
                        local lang = vim.treesitter.language.get_lang(args.match)
                        if not lang then return end
                        ts.install(lang):await(function()
                            pcall(vim.treesitter.start, args.buf)
                        end)
                    end,
                })
            end,
        },
        { "tpope/vim-fugitive" },
        {
            "ThePrimeagen/harpoon",
            branch = "harpoon2",
            opts = {
                settings = {
                    save_on_toggle = true
                }
            },
            config = function(_, opts)
                require("harpoon").setup(opts)
            end,
            keys = {
                { "<leader>a", function() require("harpoon"):list():add() end, desc = "Harpoon add file" },
                { "<leader>h", function() local h = require("harpoon") h.ui:toggle_quick_menu(h:list()) end, desc = "Harpoon quick menu" },
                { "<leader>1", function() require("harpoon"):list():select(1) end, desc = "Harpoon 1" },
                { "<leader>2", function() require("harpoon"):list():select(2) end, desc = "Harpoon 2" },
                { "<leader>3", function() require("harpoon"):list():select(3) end, desc = "Harpoon 3" },
                { "<leader>4", function() require("harpoon"):list():select(4) end, desc = "Harpoon 4" },
                { "<leader>5", function() require("harpoon"):list():select(5) end, desc = "Harpoon 5" },
            },
        },
        {
            "echasnovski/mini.nvim",
            version = false,
            config = function()
                require("mini.icons").setup()
                require("mini.snippets").setup()
                require("mini.surround").setup()
            end
        },
        {
            "folke/snacks.nvim",
            priority = 1000,
            lazy = false,
            ---@type snacks.Config
            opts = {
                bufdelete = { enabled = true },
                indent = { enabled = true },
                input = { enabled = true },
                lazygit = { enabled = true },
                picker = { enabled = true },
                notifier = {
                    enabled = true,
                    timeout = 3000,
                },
                terminal = { enabled = true },
            },
            matchers = {
                frecency = true,
                cwd_bonus = true
            },
            file = {
                min_width = 60,
                hidden = true
            },
            keys = {
                { "<leader>lg", function() Snacks.lazygit.open() end, desc = "Open Lazygit" },
                { "<leader><space>", function() Snacks.picker.smart() end, desc = "Smart Find Files" },
                { "<leader>ff", function() Snacks.picker.files() end, desc = "Find Files" },
                { "<leader>fp", function() Snacks.picker.projects({ dev = {"~/dotfiles"} }) end, desc = "Projects" },
                -- Git
                { "<leader>gb", function() Snacks.picker.git_branches() end, desc = "Git Branches" },
                { "<leader>gl", function() Snacks.picker.git_log() end, desc = "Git Log" },
                { "<leader>gs", function() Snacks.picker.git_status() end, desc = "Git Status" },

                { "<leader>/", function() Snacks.picker.grep() end, desc = "Grep" },
                { "<c-t>", function() Snacks.terminal() end, desc = "Toggle Terminal" },

                { "<leader>,", function() Snacks.picker.buffers() end, desc = "Buffers" },
                { "<leader>sb", function() Snacks.picker.grep_buffers() end, desc = "Grep Open Buffers" },
                { "<leader>bd", function() Snacks.bufdelete() end, desc = "Delete Buffer" },

                -- LSP
                { "gd", function() Snacks.picker.lsp_definitions() end, desc = "Goto Definition" },
                { "gD", function() Snacks.picker.lsp_declarations() end, desc = "Goto Declaration" },
                { "gr", function() Snacks.picker.lsp_references() end, nowait = true, desc = "References" },
                { "gI", function() Snacks.picker.lsp_implementations() end, desc = "Goto Implementation" },
                { "gy", function() Snacks.picker.lsp_type_definitions() end, desc = "Goto T[y]pe Definition" },
                { "<leader>ss", function() Snacks.picker.lsp_symbols() end, desc = "LSP Symbols" },
                { "<leader>sS", function() Snacks.picker.lsp_workspace_symbols() end, desc = "LSP Workspace Symbols" },
            }
        },
        {
            "folke/flash.nvim",
            event = "VeryLazy",
            ---@type Flash.Config
            opts = {},
            -- stylua: ignore
            keys = {
                { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
                { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
                { "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
                { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
                { "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
            }
        },
        {
            "folke/lazydev.nvim",
            ft = "lua", -- only load on lua files
            opts = {
                library = {
                    -- See the configuration section for more details
                    -- Load luvit types when the `vim.uv` word is found
                    { path = "${3rd}/luv/library", words = { "vim%.uv" } },
                    { path = "snacks.nvim", words = { "Snacks" } },
                },
            },
        },
        {
            'saghen/blink.cmp',
            version = '1.*',
            ---@module 'blink.cmp'
            ---@type blink.cmp.Config
            opts = {
                completion = {
                    ghost_text = {
                        enabled = true,
                        show_with_menu = true
                    }
                },
                keymap = {
                    preset = "super-tab"
                },
            }
        },
        {
            'stevearc/oil.nvim',
            ---@module 'oil'
            ---@type oil.SetupOpts
            opts = {
                view_options = {
                    show_hidden = true
                }
            },
            dependencies = { "nvim-tree/nvim-web-devicons" },
            -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
            lazy = false,
        },
        {
            "rachartier/tiny-inline-diagnostic.nvim",
            event = "VeryLazy",
            priority = 1000,
            opts = {
                add_messages = {
                    display_count = true,
                },
                multilines = {
                    enabled = true,
                    always_show = true,
                },
                show_all_diags_on_cursorline = true
            },
            keys = {
                { "<leader>de", "<cmd>TinyInlineDiag enable<cr>", desc = "Enable diagnostics" },
                { "<leader>dd", "<cmd>TinyInlineDiag disable<cr>", desc = "Disable diagnostics" },
                { "<leader>dt", "<cmd>TinyInlineDiag toggle<cr>", desc = "Toggle diagnostics" },
                { "<leader>dc", "<cmd>TinyInlineDiag toggle_cursor_only<cr>", desc = "Toggle cursor-only diagnostics" },
            },
            config = function()
                require("tiny-inline-diagnostic").setup()
                vim.diagnostic.config({ virtual_text = false }) -- Disable Neovim's default virtual text diagnostics
            end,
        },
        {
            "stevearc/conform.nvim",
            opts = function()
                local util = require("conform.util")

                local project_root = util.root_file({
                    "pyproject.toml",
                    "ruff.toml",
                    ".ruff.toml",
                    "package.json",
                    ".git",
                })

                return {
                    formatters_by_ft = {
                        python = { "isort", "black", "ruff_format" },
                        typescript = { "prettier" },
                        typescriptreact = { "prettier" },
                    },

                    formatters = {
                        isort = {
                            cwd = project_root,
                            require_cwd = true,
                        },
                        black = {
                            cwd = project_root,
                            require_cwd = true,
                        },
                        ruff_format = {
                            cwd = project_root,
                            require_cwd = true,
                        },
                        prettier = {
                            cwd = project_root,
                            require_cwd = true,
                        },
                    },
                }
            end,
        }
    }
})
vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = "*",
    callback = function(args)
        require("conform").format({ bufnr = args.buf })
    end,
})
