return {
    'andweeb/presence.nvim',
    config = function()
        require('presence').setup {
            auto_update = true,
            neovim_image_text = 'Code editor',
            main_image = 'file',
            client_id = '793271441293967371',
            log_level = nil,
            debounce_timeout = 10,
            enable_line_number = false,
            blacklist = { 'NvimTree' },
            buttons = true,
            file_assets = {
                cpp = { 'C++ source file', 'https://i.imgur.com/93XPwi2.png' },
                hpp = { 'C++ header file', 'https://i.imgur.com/93XPwi2.png' },
            },
            show_time = true,
            editing_text = 'File: %s',
            file_explorer_text = 'Browsing %s',
            git_commit_text = 'Committing changes',
            plugin_manager_text = 'Managing plugins',
            reading_text = 'Reading: %s',
            workspace_text = 'Project: %s',
            line_number_text = 'Line %s out of %s',
        }
    end,
}
