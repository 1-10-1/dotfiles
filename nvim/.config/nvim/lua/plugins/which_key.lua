return {
    'folke/which-key.nvim',
    event = 'VimEnter',
    opts = {
        delay = 250,
        icons = {
            mappings = true,
        },
        spec = {
            {
                '<leader>s',
                group = '[S]earch',
                icon = { icon = '', color = 'cyan' },
            },
            {
                '<leader>t',
                group = '[T]oggle',
                icon = { icon = '', color = 'green' },
            },
            {
                '<leader>g',
                group = 'Git',
                mode = { 'n', 'v' },
                icon = { icon = '', color = 'red' },
            },
            {
                '<leader>|',
                group = 'Snippets',
                mode = { 'n', 'v' },
                icon = { icon = '', color = 'yellow' },
            },
            {
                '<leader>x',
                group = 'Trouble',
                mode = { 'n' },
                icon = { icon = '', color = 'red' },
            },
            {
                '<leader>d',
                group = 'Diagnostics',
                mode = { 'n' },
                icon = { icon = '', color = 'orange' },
            },
            {
                '<leader>l',
                group = 'LSP',
                mode = { 'n' },
                icon = { icon = '', color = 'blue' },
            },
        },
    },
}
