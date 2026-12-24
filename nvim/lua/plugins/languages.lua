return {
    {
        "mason-org/mason.nvim",
        opts = { ensure_installed = { "isort", "rust-analyzer" } },
    },
    {
        "stevearc/conform.nvim",
        opts = function(_, opts)
            local project_root = require("conform.util").root_file({
                "pyproject.toml",
                "ruff.toml",
                ".ruff.toml",
                "package.json",
                ".git",
            })
            -- Black and Ruff format the same code. Keep Black and import sorting,
            -- and let LazyVim own the single format-on-save hook.
            opts.formatters_by_ft.python = { "isort", "black" }
            for _, name in ipairs({ "isort", "black", "prettier" }) do
                opts.formatters[name] = vim.tbl_deep_extend("force", opts.formatters[name] or {}, {
                    cwd = project_root,
                    require_cwd = true,
                })
            end
        end,
    },
    {
        "zbirenbaum/copilot.lua",
        -- Authenticate interactively with :Copilot auth after installation.
        build = false,
    },
}
