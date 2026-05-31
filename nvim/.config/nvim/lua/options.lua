vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- vim.g.loaded_netrwPlugin = 1
vim.g.netrw_banner = 0
-- vim.g.loaded_netrw = 1

vim.g.have_nerd_font = true

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = 'a'
vim.opt.showmode = false
vim.opt.breakindent = true
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.laststatus = 3
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.smartcase = true
vim.opt.signcolumn = 'yes'
vim.opt.colorcolumn = "0"
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.list = true
vim.opt.inccommand = 'split'
vim.opt.scrolloff = 8
vim.opt.confirm = true
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.tabstop = 4
vim.opt.termguicolors = true
vim.opt.backup = false
vim.opt.conceallevel = 2
vim.opt.hlsearch = false
vim.opt.numberwidth = 3
vim.opt.undodir = vim.fn.stdpath("data") .. "/undodir"
vim.opt.autowrite = true
vim.opt.completeopt = 'menu,menuone,noselect'
vim.opt.expandtab = true
vim.opt.pumheight = 6
vim.opt.sessionoptions =
    { 'buffers', 'curdir', 'tabpages', 'winsize', 'help', 'globals', 'skiprtp', 'folds' }
vim.opt.shiftround = true
vim.opt.sidescrolloff = 7
vim.opt.spelllang = { 'en' }
vim.opt.smartindent = true
vim.opt.splitkeep = 'screen'
vim.opt.undolevels = 9999
vim.opt.virtualedit = 'block'
vim.opt.wildmode = 'longest:full,full'
vim.opt.wrap = false

vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.opt.fillchars = {
    foldopen = '',
    foldclose = '',
    -- fold = '⸱',
    fold = ' ',
    foldsep = ' ',
    diff = '╱',
    eob = ' ',
}

vim.opt.clipboard:append('unnamedplus')
vim.opt.isfname:append("@-@")
vim.opt.guicursor = ""

vim.o.cmdheight = 0
