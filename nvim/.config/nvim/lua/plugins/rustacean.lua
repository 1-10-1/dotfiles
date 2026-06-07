vim.g.rustaceanvim = {
    tools = {},
    server = {
        on_attach = function(client, bufnr)
            local bufnr = vim.api.nvim_get_current_buf()
            vim.keymap.set('n', '<leader>la', function()
                vim.cmd.RustLsp 'codeAction' -- supports rust-analyzer's grouping
                -- or vim.lsp.buf.codeAction() if you don't want grouping.
            end, { silent = true, buffer = bufnr })
            vim.keymap.set(
                'n',
                'K', -- Override Neovim's built-in hover keymap with rustaceanvim's hover actions
                function()
                    vim.cmd.RustLsp { 'hover', 'actions' }
                end,
                { silent = true, buffer = bufnr }
            )
        end,
        default_settings = {
            -- rust-analyzer language server configuration
            ['rust-analyzer'] = {
                cargo = {
                    allTargets = true,
                    features = 'all',
                },
                procMacro = {
                    enable = true,
                    ignored = {
                        leptos_macro = {
                            'component',
                            'server',
                        },
                    },
                },
                checkOnSave = {
                    enable = true,
                    command = 'clippy',
                },
                inlayHints = {
                    typeHints = { enable = true },
                    parameterHints = { enable = true },
                    closingBraceHints = { enable = true },
                },
                check = {
                    command = 'clippy',
                    ignore = { 'dead_code', 'unused_imports', 'unused_variables' },
                },
                completion = {
                    addColonsToModule = true,
                    snippets = {
                        custom = {
                            thread_spawn = {
                                body = 'std::thread::spawn(move || {\n    $0\n});',
                                description = 'Spawn a thread',
                            },
                        },
                    },
                },
            },
        },
    },
    -- DAP configuration
    dap = {},
}

return {
    'mrcjkb/rustaceanvim',
    -- To avoid being surprised by breaking changes,
    -- I recommend you set a version range
    version = '^9',
    -- This plugin implements proper lazy-loading (see :h lua-plugin-lazy).
    -- No need for lazy.nvim to lazy-load it.
    lazy = false,
}
