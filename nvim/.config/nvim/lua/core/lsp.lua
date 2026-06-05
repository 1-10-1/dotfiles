-- Diagnostics {{{
local diagnostic_icons = {
    Error = ' ',
    Warn = ' ',
    Info = ' ',
    Hint = '󰌵 ',
}

vim.diagnostic.config {
    -- Show diagnostic text only on the current line.
    -- Keeps the buffer beautiful instead of polluted.

    virtual_text = false,
    -- virtual_text = {
    --     current_line = true,
    --     spacing = 4,
    --     prefix = function(diagnostic)
    --         local icons = {
    --             [vim.diagnostic.severity.ERROR] = diagnostic_icons.Error,
    --             [vim.diagnostic.severity.WARN] = diagnostic_icons.Warn,
    --             [vim.diagnostic.severity.INFO] = diagnostic_icons.Info,
    --             [vim.diagnostic.severity.HINT] = diagnostic_icons.Hint,
    --         }
    --         return icons[diagnostic.severity] or '●'
    --     end,
    -- },

    -- Keep this off unless you want diagnostics as full extra lines.
    virtual_lines = false,

    -- Gutter signs.
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = diagnostic_icons.Error,
            [vim.diagnostic.severity.WARN] = diagnostic_icons.Warn,
            [vim.diagnostic.severity.INFO] = diagnostic_icons.Info,
            [vim.diagnostic.severity.HINT] = diagnostic_icons.Hint,
        },
        numhl = {
            [vim.diagnostic.severity.ERROR] = 'DiagnosticError',
            [vim.diagnostic.severity.WARN] = 'DiagnosticWarn',
            [vim.diagnostic.severity.INFO] = 'DiagnosticInfo',
            [vim.diagnostic.severity.HINT] = 'DiagnosticHint',
        },
    },

    underline = false,
    update_in_insert = false,
    severity_sort = true,

    float = {
        border = 'rounded',
        source = 'if_many',
        header = '',
        prefix = function(diagnostic)
            local icons = {
                [vim.diagnostic.severity.ERROR] = diagnostic_icons.Error,
                [vim.diagnostic.severity.WARN] = diagnostic_icons.Warn,
                [vim.diagnostic.severity.INFO] = diagnostic_icons.Info,
                [vim.diagnostic.severity.HINT] = diagnostic_icons.Hint,
            }
            return icons[diagnostic.severity] or '● '
        end,
    },
}
-- }}}

-- Improve LSPs UI {{{
local icons = {
    Class = ' ',
    Color = ' ',
    Constant = ' ',
    Constructor = ' ',
    Enum = ' ',
    EnumMember = ' ',
    Event = ' ',
    Field = ' ',
    File = ' ',
    Folder = ' ',
    Function = '󰊕 ',
    Interface = ' ',
    Keyword = ' ',
    Method = 'ƒ ',
    Module = '󰏗 ',
    Property = ' ',
    Snippet = ' ',
    Struct = ' ',
    Text = ' ',
    Unit = ' ',
    Value = ' ',
    Variable = ' ',
}

local completion_kinds = vim.lsp.protocol.CompletionItemKind
for i, kind in ipairs(completion_kinds) do
    completion_kinds[i] = icons[kind] and icons[kind] .. kind or kind
end
-- }}}

-- Lsp capabilities and on_attach {{{
-- Here we grab default Neovim capabilities and extend them with ones we want on top
local base = vim.lsp.protocol.make_client_capabilities()

local capabilities =
    vim.tbl_deep_extend('force', base, require('blink.cmp').get_lsp_capabilities({}, false), {
        textDocument = {
            foldingRange = { dynamicRegistration = true, lineFoldingOnly = true },
            semanticTokens = { multilineTokenSupport = true },
            completion = { completionItem = { snippetSupport = true } },
            codeAction = { valueSet = vim.tbl_values(require('vim.lsp.protocol').CodeActionKind) },
        },
    })

vim.lsp.config('*', {
    capabilities = capabilities,
    -- on_attach = function(client, bufnr) end,
})
-- }}}

for _, bind in ipairs { 'grn', 'gra', 'gri', 'grr' } do
    pcall(vim.keymap.del, 'n', bind)
end

-- Create keybindings, commands, inlay hints and autocommands on LSP attach {{{
vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(ev)
        local bufnr = ev.buf
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if not client then
            return
        end
        ---@diagnostic disable-next-line need-check-nil
        if client.server_capabilities.completionProvider then
            vim.bo[bufnr].omnifunc = 'v:lua.vim.lsp.omnifunc'
            -- vim.bo[bufnr].omnifunc = "v:lua.MiniCompletion.completefunc_lsp"
        end
        ---@diagnostic disable-next-line need-check-nil
        if client.server_capabilities.definitionProvider then
            vim.bo[bufnr].tagfunc = 'v:lua.vim.lsp.tagfunc'
        end

        --- Disable semantic tokens
        ---@diagnostic disable-next-line need-check-nil
        client.server_capabilities.semanticTokensProvider = nil

        -- All the keymaps
        local map = vim.keymap.set
        local lsp = vim.lsp
        local opts = { silent = true }
        local function opt(desc, others)
            return vim.tbl_extend('force', opts, { desc = desc }, others or {})
        end

        map('n', 'gD', function()
            local ok, diag = pcall(require, 'extras.definition')
            if ok then
                diag.get_def()
            end
        end, opt 'Get the definition in a float')

        map('n', '<leader>df', vim.diagnostic.open_float, opt 'Open diagnostic in float')
        map('n', '<C-k>', lsp.buf.signature_help, opts)

        -- disable the default binding first before using a custom one
        pcall(vim.keymap.del, 'n', 'K', { buffer = ev.buf })
        map('n', 'K', function()
            lsp.buf.hover { border = 'single', max_height = 30, max_width = 120 }
        end, opt 'Toggle hover')

        map('n', '<Leader>lF', vim.cmd.FormatToggle, opt 'Toggle AutoFormat')
        map('n', '<Leader>la', lsp.buf.code_action, opt 'Code Action')
        map('n', '<Leader>li', vim.cmd.LspInfo, opt 'LspInfo')
        map('n', '<Leader>lr', lsp.buf.rename, opt 'Rename')

        map('n', '<Leader>lh', function()
            lsp.inlay_hint.enable(not lsp.inlay_hint.is_enabled {})
        end, opt 'Toggle Inlayhints')

        -- diagnostic mappings
        map('n', '<Leader>dD', function()
            local ok, diag = pcall(require, 'extras.workspace-diagnostic')
            if ok then
                for _, cur_client in ipairs(vim.lsp.get_clients { bufnr = 0 }) do
                    diag.populate_workspace_diagnostics(cur_client, 0)
                end
                vim.notify 'INFO: Diagnostic populated'
            end
        end, opt 'Popluate diagnostic for the whole workspace')

        map('n', ']d', function()
            vim.diagnostic.jump { count = 1, float = true }
        end, opt 'Next Diagnostic')
        map('n', '[d', function()
            vim.diagnostic.jump { count = -1, float = true }
        end, opt 'Prev Diagnostic')
        map('n', '<Leader>dv', function()
            vim.diagnostic.config { virtual_text = not vim.diagnostic.config().virtual_text }
        end, opt 'Toggle diagnostic virtual text')
        -- stylua: ignore end
    end,
})

vim.lsp.enable {
    'lua_ls',
    'sqls',
    'clangd',
    'rust_analyzer',
    'vtsls',
    'vue_ls',
    'cssls',
    'tailwindcss',
    'jsonls',
}

vim.api.nvim_create_autocmd('FileType', {
    pattern = 'python',
    callback = function()
        local ok, venv = pcall(require, 'extras.venv')
        if ok then
            venv.setup()
        end
        local root = vim.fs.root(0, {
            'pyproject.toml',
            'setup.py',
            'setup.cfg',
            'requirements.txt',
            'Pipfile',
            'pyrightconfig.json',
            '.git',
            vim.uv.cwd(),
        })
        local client = vim.lsp.start(
            vim.tbl_extend('force', vim.lsp.config.basedpyright, { root_dir = root }),
            { attach = false }
        )
        if client then
            vim.lsp.buf_attach_client(0, client)
        end
    end,
})

-- Start, Stop, Restart, Log commands {{{
vim.api.nvim_create_user_command('LspStart', function()
    vim.cmd.e()
end, { desc = 'Starts LSP clients in the current buffer' })

vim.api.nvim_create_user_command('LspStop', function(opts)
    for _, client in ipairs(vim.lsp.get_clients { bufnr = 0 }) do
        if opts.args == '' or opts.args == client.name then
            client:stop(true)
            vim.notify(client.name .. ': stopped')
        end
    end
end, {
    desc = 'Stop all LSP clients or a specific client attached to the current buffer.',
    nargs = '?',
    complete = function(_, _, _)
        local clients = vim.lsp.get_clients { bufnr = 0 }
        local client_names = {}
        for _, client in ipairs(clients) do
            table.insert(client_names, client.name)
        end
        return client_names
    end,
})

vim.api.nvim_create_user_command('LspRestart', function()
    local detach_clients = {}
    for _, client in ipairs(vim.lsp.get_clients { bufnr = 0 }) do
        client:stop(true)
        if vim.tbl_count(client.attached_buffers) > 0 then
            detach_clients[client.name] = { client, vim.lsp.get_buffers_by_client_id(client.id) }
        end
    end
    local timer = vim.uv.new_timer()
    if not timer then
        return vim.notify 'Servers are stopped but havent been restarted'
    end
    timer:start(
        100,
        50,
        vim.schedule_wrap(function()
            for name, client in pairs(detach_clients) do
                local client_id = vim.lsp.start(client[1].config, { attach = false })
                if client_id then
                    for _, buf in ipairs(client[2]) do
                        vim.lsp.buf_attach_client(buf, client_id)
                    end
                    vim.notify(name .. ': restarted')
                end
                detach_clients[name] = nil
            end
            if next(detach_clients) == nil and not timer:is_closing() then
                timer:close()
            end
        end)
    )
end, {
    desc = 'Restart all the language client(s) attached to the current buffer',
})

vim.api.nvim_create_user_command('LspLog', function()
    vim.cmd.vsplit(vim.lsp.log.get_filename())
end, {
    desc = 'Get all the lsp logs',
})

vim.api.nvim_create_user_command('LspInfo', function()
    vim.cmd 'silent checkhealth vim.lsp'
end, {
    desc = 'Get all the information about all LSP attached',
})
-- }}}
