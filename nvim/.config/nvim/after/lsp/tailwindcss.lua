return {
    on_attach = function(client, _)
        if vim.lsp.document_color then
            -- kill the default ugly background renderer
            vim.lsp.document_color.enable(false, {
                client_id = client.id,
            })
        end
    end,
}
