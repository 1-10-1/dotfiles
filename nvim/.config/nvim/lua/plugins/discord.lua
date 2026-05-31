return {
    'vyfor/cord.nvim',
    opts = {
        enabled = false,
        log_level = vim.log.levels.OFF,
        editor = {
            client = 'neovim',
            tooltip = 'The Supreme Text Editor',
            icon = nil,
        },
        display = {
            theme = 'atom',
            flavor = 'dark',
            view = 'full',
            swap_fields = false,
            swap_icons = false,
        },
        timestamp = {
            enabled = true,
            reset_on_idle = false,
            reset_on_change = false,
            shared = false,
        },
        idle = {
            enabled = false,
            timeout = 300000,
            show_status = true,
            ignore_focus = true,
            unidle_on_focus = true,
            smart_idle = true,
            details = 'Idling',
            state = nil,
            tooltip = '💤',
            icon = nil,
        },
        text = {
            default = nil,
            workspace = function(opts)
                return 'In ' .. opts.workspace
            end,
            viewing = function(opts)
                return 'Viewing ' .. opts.filename
            end,
            editing = function(opts)
                return 'Editing ' .. opts.filename
            end,
            file_browser = function(opts)
                return 'Browsing files in ' .. opts.name
            end,
            plugin_manager = function(opts)
                return 'Managing plugins in ' .. opts.name
            end,
            lsp = function(opts)
                return 'Configuring LSP in ' .. opts.name
            end,
            docs = function(opts)
                return 'Reading ' .. opts.name
            end,
            vcs = function(opts)
                return 'Committing changes in ' .. opts.name
            end,
            notes = function(opts)
                return 'Taking notes in ' .. opts.name
            end,
            debug = function(opts)
                return 'Debugging in ' .. opts.name
            end,
            test = function(opts)
                return 'Testing in ' .. opts.name
            end,
            diagnostics = function(opts)
                return 'Fixing problems in ' .. opts.name
            end,
            games = function(opts)
                return 'Playing ' .. opts.name
            end,
            terminal = function(opts)
                return 'Running commands in ' .. opts.name
            end,
            dashboard = 'Home',
        },
        buttons = nil,
        -- buttons = {
        --   {
        --     label = 'View Repository',
        --     url = function(opts) return opts.repo_url end,
        --   },
        -- },
        assets = nil,
        variables = nil,
        hooks = {
            ready = nil,
            shutdown = nil,
            pre_activity = nil,
            post_activity = nil,
            idle_enter = nil,
            idle_leave = nil,
            workspace_change = nil,
            buf_enter = nil,
        },
        extensions = nil,
        advanced = {
            plugin = {
                autocmds = true,
                cursor_update = 'on_hold',
                match_in_mappings = true,
                debounce = {
                    delay = 50,
                    interval = 750,
                },
            },
            server = {
                update = 'fetch',
                pipe_path = nil,
                executable_path = nil,
                timeout = 300000,
            },
            discord = {
                pipe_paths = nil,
                reconnect = {
                    enabled = false,
                    interval = 5000,
                    initial = true,
                },
                sync = {
                    enabled = true,
                    mode = 'periodic',
                    interval = 12000,
                    reset_on_update = true,
                    pad = true,
                },
            },
            workspace = {
                root_markers = {
                    '.git',
                    '.gitignore',
                    '.hg',
                    '.svn',
                },
                limit_to_cwd = false,
            },
        },
    },
}
-- return {
--     'andweeb/presence.nvim',
--     config = function()
--         require('presence').setup {
--             auto_update = true,
--             neovim_image_text = 'Code editor',
--             main_image = 'file',
--             client_id = '793271441293967371',
--             log_level = nil,
--             debounce_timeout = 10,
--             enable_line_number = false,
--             blacklist = { 'NvimTree' },
--             buttons = true,
--             file_assets = {
--                 cpp = { 'C++ source file', 'https://i.imgur.com/93XPwi2.png' },
--                 hpp = { 'C++ header file', 'https://i.imgur.com/93XPwi2.png' },
--             },
--             show_time = true,
--             editing_text = 'File: %s',
--             file_explorer_text = 'Browsing %s',
--             git_commit_text = 'Committing changes',
--             plugin_manager_text = 'Managing plugins',
--             reading_text = 'Reading: %s',
--             workspace_text = 'Project: %s',
--             line_number_text = 'Line %s out of %s',
--         }
--     end,
-- }
