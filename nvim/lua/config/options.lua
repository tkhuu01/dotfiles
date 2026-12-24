vim.g.mapleader = ","
vim.g.maplocalleader = ","

-- Use Copilot's automatic inline predictions, with LazyVim handling Tab.
vim.g.ai_cmp = false
vim.g.lazyvim_python_lsp = "pyrefly"
vim.g.lazyvim_prettier_needs_config = true

local opt = vim.opt
opt.background = "dark"
opt.showmatch = true
opt.showtabline = 0
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.foldlevel = 100
opt.visualbell = true
opt.wildmode = { "longest", "list", "full" }
opt.diffopt:append("algorithm:patience")
opt.listchars = { tab = "> ", lead = "·", trail = "-", extends = ">", precedes = "<", nbsp = "+" }
