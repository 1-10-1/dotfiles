return {
    'nvim-telescope/telescope.nvim',
    event = 'VimEnter',
    dependencies = {
        'nvim-lua/plenary.nvim',
        'nvim-telescope/telescope-ui-select.nvim',
        'echasnovski/mini.icons',
        'smartpde/telescope-recent-files',

        {
            'nvim-telescope/telescope-fzf-native.nvim',

            build = 'make',

            cond = function()
                return vim.fn.executable 'make' == 1
            end,
        },
    },
    config = function()
        -- Two important keymaps to use while in Telescope are:
        --  - Insert mode: <c-/>
        --  - Normal mode: ?

        require('telescope').setup {
            defaults = { file_ignore_patterns = { '^lib/', '^external/' } },
            extensions = {
                ['ui-select'] = {
                    require('telescope.themes').get_dropdown(),
                },
            },
        }

        require('telescope').load_extension 'fzf'
        require('telescope').load_extension 'harpoon'
        require('telescope').load_extension 'ui-select'
        require('telescope').load_extension 'recent_files'

        local builtin = require 'telescope.builtin'
        vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
        vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = '[S]earch [K]eymaps' })
        vim.keymap.set('n', '<leader>sF', builtin.find_files, { desc = '[S]earch [F]iles' })
        vim.keymap.set('n', '<leader>st', builtin.builtin, { desc = '[S]earch Select [T]elescope' })
        vim.keymap.set('n', '<leader>sf', builtin.git_files, { desc = '[S]earch by git [F]' })
        vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = '[S]earch by [G]rep' })
        vim.keymap.set('n', '<leader>sc', builtin.lsp_incoming_calls, { desc = '[S]earch [C]alls' })
        vim.keymap.set(
            'n',
            '<leader>ss',
            builtin.lsp_document_symbols,
            { desc = '[S]earch document [S]ymbols' }
        )
        vim.keymap.set(
            'n',
            '<leader>sS',
            builtin.lsp_workspace_symbols,
            { desc = '[S]earch workspace [S]ymbols' }
        )
        vim.keymap.set('n', 'gd', builtin.lsp_definitions, { desc = '[G]o to [D]efinition(s)' })
        vim.keymap.set('n', 'gr', builtin.lsp_references, { desc = '[G]o to [R]eferences' })
        vim.keymap.set(
            'n',
            'gi',
            builtin.lsp_implementations,
            { desc = '[G]o to [I]mplementation(s)' }
        )
        vim.keymap.set(
            'n',
            '<leader>s.',
            builtin.oldfiles,
            { desc = '[S]earch Recent Files ("." for repeat)' }
        )
        vim.keymap.set(
            'n',
            '<leader><leader>',
            builtin.buffers,
            { desc = '[ ] Find existing buffers' }
        )
        vim.keymap.set(
            'n',
            '<leader>/',
            builtin.current_buffer_fuzzy_find,
            { desc = '[/] Fuzzily search in current buffer' }
        )

        -- It's also possible to pass additional configuration options.
        --  See `:help telescope.builtin.live_grep()` for information about particular keys
        vim.keymap.set('n', '<leader>s/', function()
            builtin.live_grep {
                grep_open_files = true,
                prompt_title = 'Live Grep in Open Files',
            }
        end, { desc = '[S]earch [/] in Open Files' })

        -- Shortcut for searching your Neovim configuration files
        vim.keymap.set('n', '<leader>sn', function()
            builtin.find_files { cwd = vim.fn.stdpath 'config' }
        end, { desc = '[S]earch [N]eovim files' })
    end,
}
