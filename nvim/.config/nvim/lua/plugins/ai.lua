return {
    -- {
    --     'coder/claudecode.nvim',
    --     dependencies = { 'folke/snacks.nvim' },
    --     config = true,
    --     -- `cmd` lets lazy.nvim create command stubs that load the plugin on first use,
    --     -- so `:ClaudeCode` and friends work on a fresh start. Without it, a keys-only
    --     -- spec defers loading until a <leader>a* mapping is pressed and the commands
    --     -- would not exist yet.
    --     cmd = {
    --         'ClaudeCode',
    --         'ClaudeCodeFocus',
    --         'ClaudeCodeSelectModel',
    --         'ClaudeCodeAdd',
    --         'ClaudeCodeSend',
    --         'ClaudeCodeTreeAdd',
    --         'ClaudeCodeStatus',
    --         'ClaudeCodeStart',
    --         'ClaudeCodeStop',
    --         'ClaudeCodeOpen',
    --         'ClaudeCodeClose',
    --         'ClaudeCodeDiffAccept',
    --         'ClaudeCodeDiffDeny',
    --         'ClaudeCodeCloseAllDiffs',
    --     },
    --     keys = {
    --         { '<leader>a', nil, desc = 'AI/Claude Code' },
    --         { '<leader>ac', '<cmd>ClaudeCode<cr>', desc = 'Toggle Claude' },
    --         { '<leader>af', '<cmd>ClaudeCodeFocus<cr>', desc = 'Focus Claude' },
    --         { '<leader>ar', '<cmd>ClaudeCode --resume<cr>', desc = 'Resume Claude' },
    --         { '<leader>aC', '<cmd>ClaudeCode --continue<cr>', desc = 'Continue Claude' },
    --         { '<leader>am', '<cmd>ClaudeCodeSelectModel<cr>', desc = 'Select Claude model' },
    --         { '<leader>ab', '<cmd>ClaudeCodeAdd %<cr>', desc = 'Add current buffer' },
    --         { '<leader>as', '<cmd>ClaudeCodeSend<cr>', mode = 'v', desc = 'Send to Claude' },
    --         {
    --             '<leader>as',
    --             '<cmd>ClaudeCodeTreeAdd<cr>',
    --             desc = 'Add file',
    --             ft = { 'NvimTree', 'neo-tree', 'oil', 'minifiles', 'netrw', 'snacks_picker_list' },
    --         },
    --         -- Diff management
    --         { '<leader>aa', '<cmd>ClaudeCodeDiffAccept<cr>', desc = 'Accept diff' },
    --         { '<leader>ad', '<cmd>ClaudeCodeDiffDeny<cr>', desc = 'Deny diff' },
    --     },
    -- },
    {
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
    },
}
