return {
    cmd = { 'vscode-css-language-server', '--stdio' },
    filetypes = { 'css', 'scss', 'less' },
    root_markers = { 'package.json', '.git' },
    init_options = {
        provideFormatter = true,
    },
    settings = {
        css = {
            validate = true,
            lint = {
                unknownAtRules = 'ignore',
            },
        },
        less = {
            validate = true,
            lint = {
                unknownAtRules = 'ignore',
            },
        },
        scss = {
            validate = true,
            lint = {
                unknownAtRules = 'ignore',
            },
        },
    },
    on_attach = function(client, _)
        if vim.lsp.document_color then
            -- kill the default ugly background renderer
            vim.lsp.document_color.enable(false, {
                client_id = client.id,
            })
        end
    end,
}
