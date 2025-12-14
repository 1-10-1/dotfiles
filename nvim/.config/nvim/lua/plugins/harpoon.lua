return {
    'ThePrimeagen/harpoon',
    branch = 'harpoon2',
    dependencies = {
        'nvim-lua/plenary.nvim',
    },
    opts = {
        global_settings = {
            save_on_toggle = true,
            save_on_change = true,
        },
    },
    keys = {
        {
            '_a',
            function()
                require('harpoon.mark').add_file()
            end,
            'Add file to harpoon',
        },
        {
            '__',
            function()
                require('harpoon.ui').toggle_quick_menu()
            end,
            'Toggle harpoon menu',
        },
        {
            '_>',
            function()
                require('harpoon.ui').nav_next()
            end,
            'Navigate to the next harpoon file',
        },
        {
            '_<',
            function()
                require('harpoon.ui').nav_prev()
            end,
            'Navigate to the previous harpoon file',
        },
        {
            '_m',
            '<CMD>Telescope harpoon marks<CR>',
            'Harpoon marks',
        },
    },
}
