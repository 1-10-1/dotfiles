local map = vim.keymap.set

-- clear search highlights
map('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- map('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- window navigation
map('n', '<C-h>', '<C-w>h', { desc = 'Go to left window', remap = true })
map('n', '<C-j>', '<C-w>j', { desc = 'Go to lower window', remap = true })
map('n', '<C-k>', '<C-w>k', { desc = 'Go to upper window', remap = true })
map('n', '<C-l>', '<C-w>l', { desc = 'Go to right window', remap = true })

-- window resize
map('n', '<C-Up>', '<cmd>resize +2<cr>', { desc = 'Increase window height' })
map('n', '<C-Down>', '<cmd>resize -2<cr>', { desc = 'Decrease window height' })
map('n', '<C-Left>', '<cmd>vertical resize -2<cr>', { desc = 'Decrease window width' })
map('n', '<C-Right>', '<cmd>vertical resize +2<cr>', { desc = 'Increase window width' })

-- save file contents
map('n', '<C-s>', function()
    vim.cmd 'silent! write!'
end, { desc = 'Save file contents' })

-- remap for dealing with word wrap
map({ 'n', 'x' }, 'k', 'v:count == 0 ? "gk" : "k"', { expr = true, silent = true })
map({ 'n', 'x' }, 'j', 'v:count == 0 ? "gj" : "j"', { expr = true, silent = true })

-- better indenting
map('v', '<', '<gv')
map('v', '>', '>gv')

vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv", { desc = 'moves lines down in visual selection' })
vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv", { desc = 'moves lines up in visual selection' })

vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = 'move down in buffer with cursor centered' })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = 'move up in buffer with cursor centered' })
vim.keymap.set('n', 'n', 'nzzzv')
vim.keymap.set('n', 'N', 'Nzzzv')

-- paste over selection without loosing yanked
vim.keymap.set('x', 'p', [["_dP]])

vim.keymap.set('n', '<leader>tn', '<cmd>tabnew<cr>', { desc = 'New tab' })
vim.keymap.set('n', '<leader>tc', '<cmd>tabclose<cr>', { desc = 'Close tab' })

vim.keymap.set('n', '<A-.>', '<cmd>tabnext<cr>', { desc = 'Next tab' })
vim.keymap.set('n', '<A-,>', '<cmd>tabprevious<cr>', { desc = 'Previous tab' })

vim.keymap.set('n', '<A-1>', '1gt', { desc = 'Go to tab 1' })
vim.keymap.set('n', '<A-2>', '2gt', { desc = 'Go to tab 2' })
vim.keymap.set('n', '<A-3>', '3gt', { desc = 'Go to tab 3' })
vim.keymap.set('n', '<A-4>', '4gt', { desc = 'Go to tab 4' })
