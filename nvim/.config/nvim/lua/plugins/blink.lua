return {
    {
        'saghen/blink.cmp',
        event = 'VimEnter',
        version = '1.*',
        dependencies = {
            {
                'L3MON4D3/LuaSnip',
                version = '2.*',
                build = (function()
                    return 'make install_jsregexp'
                end)(),
                dependencies = {
                    {
                        'rafamadriz/friendly-snippets',
                        config = function()
                            require('luasnip.loaders.from_vscode').lazy_load {
                                paths = { vim.fn.stdpath 'config' .. '/snippets/' },
                            }
                        end,
                    },
                },
                opts = {},
            },
            'folke/lazydev.nvim',
            {
                'chrisgrieser/nvim-scissors',
                dependencies = 'nvim-telescope/telescope.nvim',
                opts = {
                    snippetDir = vim.fn.stdpath 'config' .. '/snippets/',
                    editSnippetPopup = {
                        height = 0.4, -- relative to the window, between 0-1
                        width = 0.6,
                        keymaps = {
                            goBackToSearch = '<BS>',
                            deleteSnippet = '<C-x>',
                            duplicateSnippet = '<C-d>',
                            openInFile = '<C-o>',
                            insertNextPlaceholder = '<C-p>',
                            showHelp = '?',
                        },
                    },
                },
                keys = {
                    {
                        '<leader>|e',
                        function()
                            require('scissors').editSnippet()
                        end,
                        desc = 'Snippet: Edit',
                    },
                    -- when used in visual mode, prefills the selection as snippet body
                    {
                        '<leader>|a',
                        function()
                            require('scissors').addNewSnippet()
                        end,
                        mode = { 'n', 'x' },
                        desc = 'Snippet: Add',
                    },
                },
            },
        },

        config = function()
            require('blink-cmp').setup {
                keymap = {
                    preset = 'enter',

                    -- Cycle forward through ghost suggestions
                    ['<C-n>'] = {
                        function(cmp)
                            return cmp.select_next { on_ghost_text = true }
                        end,
                        'fallback',
                    },

                    -- Cycle backward
                    ['<C-p>'] = {
                        function(cmp)
                            return cmp.select_prev { on_ghost_text = true }
                        end,
                        'fallback',
                    },
                },

                appearance = {
                    nerd_font_variant = 'mono',

                    kind_icons = {
                        Text = '',
                        Method = '󰊕',
                        Function = '󰊕',
                        Constructor = '',
                        Field = '󰇽',
                        Variable = '󰂡',
                        Class = '󰜁',
                        Interface = '',
                        Module = '',
                        Property = '󰜢',
                        Unit = '',
                        Value = '󰎠',
                        Enum = '',
                        Keyword = '󰌋',
                        Snippet = '󰒕',
                        Color = '󰏘',
                        Reference = '',
                        File = '',
                        Folder = '󰉋',
                        EnumMember = '',
                        Constant = '󰏿',
                        Struct = '',
                        Event = '',
                        Operator = '󰆕',
                        TypeParameter = '󰅲',
                    },
                },

                completion = {
                    documentation = { auto_show = false },
                    ghost_text = { enabled = true, show_with_menu = false },
                    menu = {
                        auto_show = true,
                        draw = {
                            -- We don't need label_description now because label and label_description are already
                            -- combined together in label by colorful-menu.nvim.
                            columns = {
                                { 'kind_icon', 'kind', gap = 1 },
                                { 'label', 'label_description', gap = 1 },
                            },
                            components = {
                                label = {
                                    text = function(ctx)
                                        return require('colorful-menu').blink_components_text(ctx)
                                    end,
                                    highlight = function(ctx)
                                        return require('colorful-menu').blink_components_highlight(
                                            ctx
                                        )
                                    end,
                                },

                                -- this whole thing is from nvim-highlight-colors
                                kind_icon = {
                                    text = function(ctx)
                                        -- default kind icon
                                        local icon = ctx.kind_icon
                                        -- if LSP source, check for color derived from documentation
                                        if ctx.item.source_name == 'LSP' then
                                            local color_item =
                                                require('nvim-highlight-colors').format(
                                                    ctx.item.documentation,
                                                    { kind = ctx.kind }
                                                )
                                            if color_item and color_item.abbr ~= '' then
                                                icon = color_item.abbr
                                            end
                                        end
                                        return icon .. ctx.icon_gap
                                    end,
                                    highlight = function(ctx)
                                        -- default highlight group
                                        local highlight = 'BlinkCmpKind' .. ctx.kind
                                        -- if LSP source, check for color derived from documentation
                                        if ctx.item.source_name == 'LSP' then
                                            local color_item =
                                                require('nvim-highlight-colors').format(
                                                    ctx.item.documentation,
                                                    { kind = ctx.kind }
                                                )
                                            if color_item and color_item.abbr_hl_group then
                                                highlight = color_item.abbr_hl_group
                                            end
                                        end
                                        return highlight
                                    end,
                                },
                            },
                        },
                    },
                },

                sources = {
                    default = { 'lsp', 'path', 'snippets', 'buffer', 'lazydev' },
                    per_filetype = {
                        -- sql = { 'dadbod' },
                        -- optionally inherit from the `default` sources
                        lua = { inherit_defaults = true, 'lazydev' },
                    },
                    providers = {
                        lazydev = { module = 'lazydev.integrations.blink', score_offset = 100 },
                        snippets = {}, -- vim.fn.stdpath('config') .. '/snippets/' by default
                    },
                },

                snippets = { preset = 'luasnip' },

                fuzzy = { implementation = 'prefer_rust_with_warning' },

                -- signature = { enabled = true },
            }

            vim.api.nvim_set_hl(0, 'BlinkCmpGhostText', { link = 'Comment' })
        end,
        opts_extend = { 'sources.default' },
    },
    {
        'xzbdmw/colorful-menu.nvim',
        config = function()
            require('colorful-menu').setup {
                ls = {
                    lua_ls = {
                        -- Maybe you want to dim arguments a bit.
                        arguments_hl = '@comment',
                    },
                    -- for lsp_config or typescript-tools
                    ts_ls = {
                        -- false means do not include any extra info,
                        -- see https://github.com/xzbdmw/colorful-menu.nvim/issues/42
                        extra_info_hl = '@comment',
                    },
                    ['rust-analyzer'] = {
                        -- Such as (as Iterator), (use std::io).
                        extra_info_hl = '@comment',
                        -- Similar to the same setting of gopls.
                        align_type_to_right = true,
                        -- See https://github.com/xzbdmw/colorful-menu.nvim/pull/36
                        preserve_type_when_truncate = true,
                    },
                    clangd = {
                        -- Such as "From <stdio.h>".
                        extra_info_hl = '@comment',
                        -- Similar to the same setting of gopls.
                        align_type_to_right = true,
                        -- the hl group of leading dot of "•std::filesystem::permissions(..)"
                        import_dot_hl = '@comment',
                        -- See https://github.com/xzbdmw/colorful-menu.nvim/pull/36
                        preserve_type_when_truncate = true,
                    },
                    -- The same applies to pyright/pylance
                    basedpyright = {
                        -- It is usually import path such as "os"
                        extra_info_hl = '@comment',
                    },
                    pylsp = {
                        extra_info_hl = '@comment',
                        -- Dim the function argument area, which is the main
                        -- difference with pyright.
                        arguments_hl = '@comment',
                    },
                    -- If true, try to highlight "not supported" languages.
                    fallback = true,
                    -- this will be applied to label description for unsupport languages
                    fallback_extra_info_hl = '@comment',
                },
                -- If the built-in logic fails to find a suitable highlight group for a label,
                -- this highlight is applied to the label.
                fallback_highlight = '@variable',
                -- If provided, the plugin truncates the final displayed text to
                -- this width (measured in display cells). Any highlights that extend
                -- beyond the truncation point are ignored. When set to a float
                -- between 0 and 1, it'll be treated as percentage of the width of
                -- the window: math.floor(max_width * vim.api.nvim_win_get_width(0))
                -- Default 60.
                max_width = 60,
            }
        end,
    },
}
