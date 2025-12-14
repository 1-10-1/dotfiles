return {
    'brenton-leighton/multiple-cursors.nvim',
    version = '*',
    opts = {},
    keys = {
        {
            '<Leader>j',
            '<Cmd>MultipleCursorsAddDown<CR>',
            mode = { 'n', 'x' },
            desc = 'Add cursor and move down',
        },
        {
            '<Leader>k',
            '<Cmd>MultipleCursorsAddUp<CR>',
            mode = { 'n', 'x' },
            desc = 'Add cursor and move up',
        },
        {
            '<Leader>c',
            '<Cmd>MultipleCursorsAddMatchesV<CR>',
            mode = { 'n', 'x' },
            desc = 'Add cursors to cword in previous area',
        },
        {
            '<Leader>d',
            '<Cmd>MultipleCursorsAddJumpNextMatch<CR>',
            mode = { 'n', 'x' },
            desc = 'Add cursor and jump to next cword',
        },
        {
            '<Leader>D',
            '<Cmd>MultipleCursorsAddJumpPrevMatch<CR>',
            mode = { 'n', 'x' },
            desc = 'Add cursor and jump to previous cword',
        },
        {
            '<Leader>l',
            '<Cmd>MultipleCursorsLock<CR>',
            mode = { 'n', 'x' },
            desc = 'Lock virtual cursors',
        },
    },
}
