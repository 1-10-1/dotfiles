return {
    cmd = { 'lua-language-server' },
    filetypes = { 'lua' },
    root_dir = function(bufnr, on_dir)
        on_dir(require('lazydev').find_workspace(bufnr))
    end,
    settings = {
        Lua = {
            telemetry = {
                enable = false,
            },
        },
    },
}
