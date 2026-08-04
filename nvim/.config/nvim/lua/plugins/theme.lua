return {
    {
        'zaldih/themery.nvim',
        lazy = false,
        config = function()
            require('themery').setup {
                themes = {
                    'base16-3024',
                    'base16-atelier-cave',
                    'base16-atelier-dune',
                    'base16-atelier-estuary',
                    'base16-atelier-forest',
                    'base16-atelier-heath',
                    'base16-atelier-plateau',
                    'base16-bespin',
                    'base16-circus',
                    'base16-darcula',
                    'base16-darktooth',
                    'base16-edge-dark',
                    'base16-embers',
                    'base16-gruvbox-dark-hard',
                    'base16-horizon-dark',
                    'base16-kanagawa',
                    'base16-material-vivid',
                    'base16-qualia',
                    'base16-selenized-black',
                    'flexoki',
                    'moonfly',
                    'sonokai',
                    'edge',
                    'onedark',
                    'gruvbox-material',
                    'gruvbox-baby',
                    'posterpole',
                    'github_dark_dimmed',
                    'ef-dream',
                    'vscode',
                    'material-darker',
                    'melange',
                    'fluoromachine',
                    'lackluster-dark',
                    'miasma',
                    'substrata',
                    'tokyodark',
                    'tokyobones',
                    'cyberdream',
                },
                livePreview = true,
            }
        end,
    },
    {
        'scottmckendry/cyberdream.nvim',
        lazy = false,
        priority = 1000,
        config = function()
            require('cyberdream').setup {
                -- Set light or dark variant
                variant = 'default', -- use "light" for the light variant. Also accepts "auto" to set dark or light colors based on the current value of `vim.o.background`

                -- Enable transparent background
                transparent = false,

                -- Reduce the overall saturation of colours for a more muted look
                saturation = 1, -- accepts a value between 0 and 1. 0 will be fully desaturated (greyscale) and 1 will be the full color (default)

                -- Enable italics comments
                italic_comments = false,

                -- Replace all fillchars with ' ' for the ultimate clean look
                hide_fillchars = false,

                -- Apply a modern borderless look to pickers like Telescope, Snacks Picker & Fzf-Lua
                borderless_pickers = false,

                -- Set terminal colors used in `:terminal`
                terminal_colors = true,

                -- Improve start up time by caching highlights. Generate cache with :CyberdreamBuildCache and clear with :CyberdreamClearCache
                cache = false,

                highlights = {},

                overrides = function(colors) -- NOTE: This function nullifies the `highlights` option
                end,

                colors = {},

                extensions = {
                    default = true,
                    base = true,
                },
            }
        end,
    },
    { 'kepano/flexoki-neovim', name = 'flexoki' },
    {
        'bluz71/vim-moonfly-colors',
        lazy = false,
        priority = 1000,
    },
    {
        'navarasu/onedark.nvim',
        priority = 1000, -- make sure to load this before all the other start plugins
        config = function()
            require('onedark').setup {
                style = 'darker',
            }
        end,
    },
    { 'builtbyleo/oc-2.nvim', lazy = false, priority = 1000 },
    {
        'armannikoyan/rusty',
        lazy = false,
        priority = 1000,
        opts = {
            transparent = true,
            italic_comments = true,
            underline_current_line = true,
            colors = {
                foreground = '#c5c8c6',
                background = '#2a2a2a',
                selection = '#373b41',
                line = '#282a2e',
                comment = '#969896',
                red = '#cc6666',
                orange = '#de935f',
                yellow = '#f0c674',
                green = '#b5bd68',
                aqua = '#8abeb7',
                blue = '#81a2be',
                purple = '#b294bb',
                window = '#4d5057',
            },
        },
        config = function(_, opts)
            require('rusty').setup(opts)
        end,
    },
    {
        'oonamo/ef-themes.nvim',
        priority = 1000,
        lazy = false,
        config = function() end,
    },
    {
        'uhs-robert/oasis.nvim',
        lazy = false,
        priority = 1000,
        config = function()
            require('oasis').setup {
                styles = {
                    bold = true, -- Enable bold text (keywords, functions, etc.)
                    italic = true, -- Enable italics (comments, certain keywords)
                    underline = true, -- Enable underlined text (matching words)
                    undercurl = true, -- Enable undercurl for diagnostics/spelling
                    strikethrough = true, -- Enable strikethrough text (deprecations)
                },

                transparent = false,
                terminal_colors = true,

                -- Contrast controls (WCAG: AA = 4.5, AAA = 7.0)
                contrast = {
                    -- Note: Light themes obey the targets below. All dark themes target 7.0 by default with only a couple of exceptions that dip to 6.5.
                    min_ratio = 1, -- Clamp 4.5–7.0; target contrast for syntax/terminal colors. Increase for more contrast, decrease for more pop.
                    force_aaa = false, -- When true, forces AAA (7.0) wherever possible; as a result some colors will appear muddy (bye bye non-primary colors).
                },

                palette_overrides = {},
                highlight_overrides = {},
            }
        end,
    },
    {
        'folke/tokyonight.nvim',
        lazy = false,
        priority = 1000,
        opts = {},
    },
    {
        'felipeagc/fleet-theme-nvim',
        priority = 1000,
        lazy = false,
        config = function() end,
    },
    {
        'Alexis12119/nightly.nvim',
        priority = 1000,
        lazy = false,
        config = function() end,
    },
    {
        'AstroNvim/astrotheme',
        priority = 1000,
        lazy = false,
        config = function()
            require('astrotheme').setup {
                termguicolors = true, -- Bool value, toggles if termguicolors are set by AstroTheme.
                terminal_color = true, -- Bool value, toggles if terminal_colors are set by AstroTheme.
                plugin_default = 'true', -- Sets how all plugins will be loaded
                -- "auto": Uses lazy / packer enabled plugins to load highlights.
                -- true: Enables all plugins highlights.
                -- false: Disables all plugins.
            }
        end,
    },
    {
        'ilof2/posterpole.nvim',
        priority = 1000,
        lazy = false,
        config = function()
            local posterpole = require 'posterpole'
            posterpole.setup {}
        end,
    },
    {
        'dgox16/oldworld.nvim',
        lazy = false,
        priority = 1000,
        opts = {},
    },
    {
        'everviolet/nvim',
        name = 'evergarden',
        priority = 1000,
        lazy = false,
        config = function()
            require('evergarden').setup {
                theme = {
                    variant = 'winter', -- 'winter'|'fall'|'spring'|'summer'
                    accent = 'orange',
                },
                editor = {
                    transparent_background = false,
                    override_terminal = true,
                    sign = { color = 'none' },
                    float = {
                        color = 'mantle',
                        solid_border = false,
                    },
                    completion = {
                        color = 'surface0',
                    },
                },
                style = {
                    tabline = { 'reverse' },
                    search = { 'reverse' },
                    incsearch = { 'reverse' },
                    types = {},
                    keyword = {},
                    comment = {},
                    diagnostics = {},
                    spell = {},
                },
                overrides = { Normal = { bg = '#2a2a2a' } },
                color_overrides = {},
            }
        end,
    },
    {
        'nyoom-engineering/oxocarbon.nvim',
        lazy = false,
        priority = 1000,
        config = function()
            vim.api.nvim_set_hl(0, 'Normal', { bg = '#2a2a2a' })
            vim.api.nvim_set_hl(0, 'NormalFloat', { bg = '#2a2a2a' })
            vim.api.nvim_set_hl(0, 'NormalNC', { bg = '#2a2a2a' })
        end,
    },
    {
        'mellow-theme/mellow.nvim',
        priority = 1000,
        config = function()
            vim.g.mellow_highlight_overrides = {
                ['NormalNC'] = { bg = '#2a2a2a' },
            }
        end,
    },
    {
        'cpea2506/one_monokai.nvim',
        lazy = false,
        priority = 1000,
        config = function()
            local trans = false

            require('one_monokai').setup {
                transparent = trans, -- Enable transparent background
                colors = {
                    fg = '#abb2bf',
                    bg = '#080808',
                    gray = '#676e7b',
                    pink = '#e06c75',
                    green = '#98c379',
                    cyan = '#56b6c2',
                    aqua = '#61afef',
                    yellow = '#e5c07b',
                    purple = '#c678dd',
                    peanut = '#f6d5a4',
                    orange = '#d19a66',
                    dark_pink = '#ff008c',
                    dark_cyan = '#2b8db3',
                    red = '#f75f5f',
                    dark_red = '#d03770',
                    white = '#d7d7ff',
                    light_gray = '#9ca3b2',
                    dark_gray = '#4b5261',
                    vulcan = '#383a3e',
                    dark_green = '#2d2e27',
                    dark_blue = '#26292f',
                    black = '#1e2024',
                    none = 'NONE',
                },
                italics = false,
            }
        end,
    },
    {
        'Shatur/neovim-ayu',
        name = 'ayu',
        priority = 1000,
        config = function()
            require('ayu').setup {
                -- overrides = {
                --     Normal = { bg = '#2a2a2a' },
                --     NormalFloat = { bg = '#2a2a2a' },
                --     ColorColumn = { bg = '#2a2a2a' },
                --     SignColumn = { bg = '#2a2a2a' },
                --     Folded = { bg = '#2a2a2a' },
                --     FoldColumn = { bg = '#2a2a2a' },
                --     CursorLine = { bg = '#2a2a2a' },
                --     CursorColumn = { bg = '#2a2a2a' },
                --     VertSplit = { bg = '#2a2a2a' },
                --     Comment = { fg = '#5A6374', italic = false }, -- more subdued comments
                -- },
            }
        end,
    },
    {
        'catppuccin/nvim',
        name = 'catppuccin',
        priority = 1000,
        config = function()
            require('catppuccin').setup {
                flavour = 'mocha',
                background = {
                    light = 'mocha',
                    dark = 'mocha',
                },
                transparent_background = false,
                styles = {
                    comments = {},
                    conditionals = {},
                    loops = {},
                    functions = {},
                    keywords = {},
                    strings = {},
                    variables = {},
                    numbers = {},
                    booleans = {},
                    properties = {},
                    types = {},
                    operators = {},
                    -- miscs = {}, -- Uncomment to turn off hard-coded styles
                },
                default_integrations = false,
                integrations = {
                    notify = true,
                    blink_cmp = {
                        enabled = true,
                        style = 'bordered',
                    },
                    gitsigns = true,
                    treesitter = true,
                    mini = {
                        enabled = true,
                        indentscope_color = '',
                    },
                    dashboard = true,
                    fidget = true,
                    leap = true,
                    mason = true,
                    dap = true,
                    dap_ui = true,
                    nvim_surround = true,
                    render_markdown = true,
                    lsp_trouble = true,
                    which_key = true,
                },
                color_overrides = {
                    all = {
                        -- base = '#2a2a2a',
                    },
                },
            }
            local sign = vim.fn.sign_define

            sign(
                'DapBreakpoint',
                { text = '●', texthl = 'DapBreakpoint', linehl = '', numhl = '' }
            )
            sign('DapBreakpointCondition', {
                text = '●',
                texthl = 'DapBreakpointCondition',
                linehl = '',
                numhl = '',
            })
            sign('DapLogPoint', { text = '◆', texthl = 'DapLogPoint', linehl = '', numhl = '' })
        end,
    },
    {
        'sainnhe/gruvbox-material',
        priority = 1000,
        lazy = false,
        config = function() end,
    },
    {
        'ellisonleao/gruvbox.nvim',
        lazy = false,
        priority = 1000,
        config = function()
            require('gruvbox').setup {
                terminal_colors = true,
                undercurl = true,
                underline = true,
                bold = true,
                italic = {
                    strings = false,
                    emphasis = true,
                    comments = true,
                    operators = false,
                    folds = true,
                },
                strikethrough = true,
                invert_selection = false,
                invert_signs = false,
                invert_tabline = false,
                invert_intend_guides = false,
                inverse = true,
                contrast = 'hard',
                palette_overrides = {},
                overrides = {
                    ['String'] = { fg = '#85d921' },
                    ['@string'] = { fg = '#85d921' },

                    ['Type'] = { fg = '#9090FF' },
                    ['Function'] = { fg = '#EED030' },

                    ['Identifier'] = { fg = '#75EEFF' },

                    ['@variable'] = { fg = '#00AAD0' },
                    ['@variable.parameter'] = {
                        italic = true,
                        fg = '#b9d3eb',
                    },
                    ['@lsp.type.parameter'] = {
                        italic = true,
                        fg = '#b9d3eb',
                    },

                    ['@constant'] = { fg = '#00AAD0' },

                    ['Boolean'] = { fg = '#FF20FF' },
                    ['StorageClass'] = { fg = '#E950A0' },
                },
                dim_inactive = false,
                transparent_mode = true,
            }
        end,
    },
    { 'rose-pine/neovim', name = 'rose-pine', lazy = true },
    { 'rebelot/kanagawa.nvim', lazy = true },
    { 'EdenEast/nightfox.nvim', lazy = true },
    { 'projekt0n/github-nvim-theme', lazy = true },
    { 'sainnhe/everforest', lazy = true },
    { 'sainnhe/sonokai', lazy = true },
    { 'sainnhe/edge', lazy = true },
    { 'savq/melange-nvim', lazy = true },
    { 'shaunsingh/nord.nvim', lazy = true },
    { 'rmehri01/onenord.nvim', lazy = true },
    { 'AlexvZyl/nordic.nvim', lazy = true },
    { 'Mofiqul/dracula.nvim', lazy = true },
    { 'Mofiqul/vscode.nvim', lazy = true },
    { 'marko-cerovac/material.nvim', lazy = true },
    { 'mcchrish/zenbones.nvim', lazy = true, dependencies = { 'rktjmp/lush.nvim' } },
    { 'Yazeed1s/oh-lucy.nvim', lazy = true },
    { 'ribru17/bamboo.nvim', lazy = true },
    { 'xero/miasma.nvim', lazy = true },
    { 'slugbyte/lackluster.nvim', lazy = true },
    { '2nthony/vitesse.nvim', lazy = true },
    { 'craftzdog/solarized-osaka.nvim', lazy = true },
    { 'loctvl842/monokai-pro.nvim', lazy = true },
    { 'tanvirtin/monokai.nvim', lazy = true },
    { 'polirritmico/monokai-nightasty.nvim', lazy = true },
    { 'bluz71/vim-nightfly-colors', lazy = true },
    { 'luisiacc/gruvbox-baby', lazy = true },
    { 'olivercederborg/poimandres.nvim', lazy = true },
    { 'tiagovla/tokyodark.nvim', lazy = true },
    { 'scottmckendry/cyberdream.nvim', lazy = true },
    { 'HoNamDuong/hybrid.nvim', lazy = true },
    { 'vague2k/vague.nvim', lazy = true },
    { 'ramojus/mellifluous.nvim', lazy = true },
    { 'kvrohit/substrata.nvim', lazy = true },
    { '0xstepit/flow.nvim', lazy = true },
    { 'maxmx03/fluoromachine.nvim', lazy = true },
    { 'sam4llis/nvim-tundra', lazy = true },
    { 'RRethy/base16-nvim', lazy = true },
    { 'miikanissi/modus-themes.nvim', lazy = true },
    { 'blazkowolf/gruber-darker.nvim', lazy = true },
}
