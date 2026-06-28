return {
    'nickjvandyke/opencode.nvim',
    version = '*',
    lazy = false,
    dependencies = {
        {
            ---@module "snacks"
            'folke/snacks.nvim',
            opts = {
                input = {},
                picker = {
                    enabled = true,
                    actions = {
                        opencode_send = function(...)
                            return require('opencode').snacks_picker_send(...)
                        end,
                    },
                    win = {
                        input = {
                            keys = {
                                ['<a-a>'] = { 'opencode_send', mode = { 'n', 'i' } },
                            },
                        },
                    },
                },
            },
        },
    },
    config = function()
        ---@type opencode.Opts
        vim.g.opencode_opts = {
            -- Your configuration, if any; goto definition on the type or field for details
        }

        vim.o.autoread = true -- Required for `vim.g.opencode_opts.events.reload`

        -- Recommended/example keymaps
        vim.keymap.set({ 'n', 'x' }, '<C-a>', function()
            require('opencode').ask '@this: '
        end, { desc = 'Ask opencode…' })
        vim.keymap.set({ 'n', 'x' }, '<C-x>', function()
            require('opencode').select()
        end, { desc = 'Select opencode…' })

        vim.keymap.set({ 'n', 'x' }, 'go', function()
            return require('opencode').operator '@this '
        end, { desc = 'Add range to opencode', expr = true })
        vim.keymap.set('n', 'goo', function()
            return require('opencode').operator '@this ' .. '_'
        end, { desc = 'Add line to opencode', expr = true })
    end,
}
