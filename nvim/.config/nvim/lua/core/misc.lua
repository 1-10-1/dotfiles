vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
    callback = function()
        vim.hl.on_yank()
    end,
})

vim.filetype.add {
    extension = {
        vert = 'glsl',
        frag = 'glsl',
        tese = 'glsl',
        tesc = 'glsl',
        geom = 'glsl',
        comp = 'glsl',
    },
}
