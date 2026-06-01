return {
    'folke/trouble.nvim',
    opts = { focus = true },
    keys = {
        {
            '<leader>xx',
            '<cmd>Trouble diagnostics toggle<cr>',
            desc = 'Diagnostics (Trouble)',
        },
        {
            '<leader>xX',
            '<cmd>Trouble diagnostics toggle filter.buf=0<cr>',
            desc = 'Buffer Diagnostics (Trouble)',
        },
        {
            '<leader>xt',
            '<cmd>Trouble todo toggle<cr>',
            desc = 'Open todos in toggle',
        },
    },
}
