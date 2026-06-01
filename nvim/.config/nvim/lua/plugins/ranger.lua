return {
    'kelly-lin/ranger.nvim',
    config = function()
        require('ranger-nvim').setup()
    end,
    keys = {
        {
            '<leader>tr',
            function()
                require('ranger-nvim').open(true)
            end,
            desc = 'Toggle ranger',
        },
    },
}
