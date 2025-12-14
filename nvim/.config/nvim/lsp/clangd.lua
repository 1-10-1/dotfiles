vim.keymap.set(
    'n',
    '<leader>lx',
    require('extras.clang_tidy_exclude').add_nolint_nextline,
    { desc = 'Suppress clang-tidy diagnostic with NOLINTNEXTLINE' }
)

vim.keymap.set(
    'n',
    '<leader>lX',
    require('extras.clang_tidy_exclude').exclude_check_under_cursor,
    { desc = 'Suppress clang-tidy diagnostic in the config' }
)

vim.keymap.set('n', '|', function()
    vim.fn.jobstart({ vim.fn.stdpath 'config' .. '/scripts/clangd_utils.py' }, {
        stdout_buffered = true,
        on_stdout = function(_, _, _)
            vim.cmd.LspRestart()
        end,
        on_stderr = function() end,
    })
end, { desc = 'Switch clangd configuration' })

vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client and client.name == 'clangd' then
            vim.keymap.set('n', '<C-\\>', function()
                -- local params = { uri = vim.uri_from_bufnr(0) }
                --
                -- vim.lsp.buf_request(
                --     0,
                --     ---@diagnostic disable-next-line: param-type-mismatch
                --     'textDocument/switchSourceHeader',
                --     params,
                --     function(err, result)
                --         if err then
                --             vim.notify('clangd error: ' .. err.message, vim.log.levels.ERROR)
                --             return
                --         end
                --         if not result or result == '' then
                --             vim.notify('No corresponding header/source found', vim.log.levels.INFO)
                --             return
                --         end
                --         vim.cmd('edit ' .. vim.uri_to_fname(result))
                --     end
                -- )

                vim.fn.jobstart({
                    vim.fn.stdpath 'config' .. '/scripts/jump_cpp_hpp.py',
                    vim.fn.expand '%:p',
                }, {
                    stdout_buffered = true,
                    on_stdout = function(_, data, _)
                        -- `data` is a table; concatenate and trim trailing whitespace/newlines
                        local file = table.concat(data, ''):gsub('%s+$', '')

                        -- Defer UI work to the main thread
                        vim.schedule(function()
                            vim.cmd('edit ' .. vim.fn.fnameescape(file))
                        end)
                    end,
                    on_stderr = function() end,
                })
            end, {
                buffer = args.buf,
                desc = 'Switch between C++ source and header file',
            })
        end
    end,
})

return {
    cmd = {
        'clangd',
        '-j=' .. 8,
        '--background-index',
        '--clang-tidy',
        '--fallback-style=llvm',
        '--all-scopes-completion',
        '--completion-style=detailed',
        '--header-insertion=iwyu',
        '--header-insertion-decorators',
        '--pch-storage=memory',
    },
    filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda', 'proto' },
    root_markers = {
        'CMakeLists.txt',
        '.clangd',
        '.clang-tidy',
        '.clang-format',
        '.git',
        vim.uv.cwd(),
    },
}
