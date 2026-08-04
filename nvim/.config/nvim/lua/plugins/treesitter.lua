local ensure_installed = {
    'bash',
    'c',
    'cpp',
    'diff',
    'html',
    'lua',
    'luadoc',
    'markdown',
    'markdown_inline',
    'query',
    'vim',
    'vimdoc',
    'python',
    'vue',
    'css',
    'slang',
}

return {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = function()
        require('nvim-treesitter').install(ensure_installed, { summary = true }):wait(300000)
        require('nvim-treesitter').update(nil, { summary = true }):wait(300000)
    end,
    config = function()
        vim.api.nvim_create_autocmd('FileType', {
            pattern = {
                'bash',
                'c',
                'cpp',
                'diff',
                'html',
                'lua',
                'luadoc',
                'markdown',
                'query',
                'vim',
                'vimdoc',
                'python',
                'vue',
                'css',
                'shaderslang',
            },
            callback = function()
                if pcall(vim.treesitter.start) then
                    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })
    end,
}
