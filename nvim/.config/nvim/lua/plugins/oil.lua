return {
    'stevearc/oil.nvim',
    lazy = false,
    opts = {
        default_file_explorer = false,
        view_options = {
            show_hidden = true,
        },
	view_options = {
		show_hidden = true,
	},
        watch_for_changes = true,
        keymaps = {
            ['<C-s>'] = false,
            ['<C-h>'] = false,
            ['<C-t>'] = false,
        },
    },
    dependencies = { 'echasnovski/mini.icons' },
    keys = {
        {
            '+',
            function()
                require('oil').open()
            end,
            desc = 'Oil',
        },
    },
}
