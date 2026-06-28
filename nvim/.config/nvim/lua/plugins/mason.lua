return {
    'WhoIsSethDaniel/mason-tool-installer.nvim',
    build = '<CMD>MasonToolsInstall<CR>',
    dependencies = {
        { 'mason-org/mason.nvim', opts = { ensure_installed = { 'codelldb' } } },
        'mason-org/mason-lspconfig.nvim',
    },
    opts = {
        ensure_installed = {
            -- language servers
            'basedpyright',
            'bashls',
            'clangd',
            'cssls',
            'gopls',
            'html-lsp',
            'lua_ls',
            'tailwindcss',
            'vtsls',
            'vue_ls',
            'zls',

            -- debug adapters
            'codelldb',

            -- formatters
            -- astyle missing
            'biome',
            'clang-format',
            'cmakelang',
            'goimports',
            'prettier',
            'ruff',
            'shfmt',
            'stylua',

            -- linters
            'eslint_d',
            -- "luacheck",
            -- "proselint",
        },
    },
}
