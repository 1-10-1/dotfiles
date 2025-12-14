vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_netrw = 1
vim.g.have_nerd_font = true
vim.o.number = true
vim.o.relativenumber = true
vim.o.mouse = 'a'
vim.o.showmode = false
vim.o.breakindent = true
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = 'yes'
vim.o.updatetime = 250
vim.o.timeoutlen = 300
vim.o.splitright = false
vim.o.splitbelow = true
vim.o.list = true
vim.o.inccommand = 'split'
vim.o.scrolloff = 4
vim.o.confirm = true

vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

vim.schedule(function()
    vim.o.clipboard = 'unnamedplus'
end)

vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.termguicolors = true
vim.opt.backup = false
vim.opt.conceallevel = 2
vim.opt.hlsearch = false
vim.opt.numberwidth = 3
vim.opt.undofile = true
vim.opt.autowrite = true -- Enable auto write
vim.opt.completeopt = 'menu,menuone,noselect'
vim.opt.expandtab = true -- Use spaces instead of tabs
vim.opt.pumheight = 9 -- Maximum number of entries in a popup
vim.opt.sessionoptions =
    { 'buffers', 'curdir', 'tabpages', 'winsize', 'help', 'globals', 'skiprtp', 'folds' }
vim.opt.shiftround = true -- Round indent
vim.opt.sidescrolloff = 7 -- Columns of context
vim.opt.spelllang = { 'en' }
vim.opt.splitkeep = 'screen'
vim.opt.undolevels = 9999
vim.opt.virtualedit = 'block' -- Allow cursor to move where there is no text in visual block mode
vim.opt.wildmode = 'longest:full,full' -- Command-line completion mode
vim.opt.winminwidth = 4 -- Minimum window width
vim.opt.wrap = true -- Disable line wrap
vim.opt.fillchars = {
    foldopen = '',
    foldclose = '',
    -- fold = '⸱',
    fold = ' ',
    foldsep = ' ',
    diff = '╱',
    eob = ' ',
}
