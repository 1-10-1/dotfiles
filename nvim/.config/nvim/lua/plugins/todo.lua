return {
    'folke/todo-comments.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    dependencies = { 'nvim-lua/plenary.nvim' },
    opts = {
        signs = true,
        sign_priority = 8,
        gui_style = {
            fg = 'NONE',
            bg = 'BOLD',
        },
        merge_keywords = true,
        colors = {
            error = { 'DiagnosticError', 'ErrorMsg', '#DC2626' },
            warning = { 'DiagnosticWarn', 'WarningMsg', '#FBBF24' },
            info = { 'DiagnosticInfo', '#2563EB' },
            hint = { 'DiagnosticHint', '#10B981' },
            default = { 'Identifier', '#7C3AED' },
            test = { 'Identifier', '#FF00FF' },
        },
        search = {
            command = 'rg',
            args = {
                '--color=never',
                '--no-heading',
                '--with-filename',
                '--line-number',
                '--column',
            },
            pattern = [[\b(KEYWORDS):]],
        },
        keywords = {
            FIX = {
                icon = '󱗗 ',
                color = 'error',
                alt = { 'FIXME', 'BUG', 'FIXIT', 'ISSUE' },
            },
            TODO = { icon = ' ', color = 'info' },
            HACK = { icon = ' ', color = 'warning', alt = { 'DONT SKIP' } },
            WARN = { icon = ' ', color = 'warning', alt = { 'WARNING', 'XXX' } },
            PERF = { icon = '󰾆 ', alt = { 'OPTIM', 'PERFORMANCE', 'OPTIMIZE' } },
            NOTE = { icon = ' ', color = 'hint', alt = { 'INFO', 'READ', 'COLORS' } },
            TEST = { icon = '󰙨 ', color = 'test', alt = { 'TESTING', 'PASSED', 'FAILED' } },
        },
        highlight = {
            multiline = true,
            multiline_pattern = '^.',
            multiline_context = 10,
            before = 'fg',
            keyword = 'fg',
            after = 'fg',
            pattern = [[.*<(KEYWORDS)\s*:]],
            comments_only = true,
            max_line_len = 400,
            exclude = {},
        },
    },

    keys = {
        {
            ']t',
            function()
                require('todo-comments').jump_next()
            end,
            'Next todo comment',
        },
        {
            '[t',
            function()
                require('todo-comments').jump_prev()
            end,
            'Previous todo comment',
        },
    },
}
