return {
    {
        'mfussenegger/nvim-lint',
        event = {
            'BufReadPre',
            'BufNewFile',
        },
        config = function()
            local lint = require 'lint'

            local function cargo_root(bufnr)
                local bufname = vim.api.nvim_buf_get_name(bufnr or 0)
                local start = vim.fs.dirname(bufname)
                if not start then
                    return vim.fn.getcwd()
                end

                local lockfile = vim.fs.find('Cargo.lock', { upward = true, path = start })[1]
                if lockfile then
                    return vim.fs.dirname(lockfile)
                end

                local manifest = vim.fs.find('Cargo.toml', { upward = true, path = start })[1]
                return manifest and vim.fs.dirname(manifest) or vim.fn.getcwd()
            end

            local function parse_clippy(diagnostics, file_name, item)
                for _, span in ipairs(item.spans or {}) do
                    if span.file_name == file_name then
                        local message = item.message
                        if span.suggested_replacement ~= vim.NIL then
                            message = message
                                .. '\nSuggested replacement:\n\n'
                                .. tostring(span.suggested_replacement)
                        end

                        table.insert(diagnostics, {
                            lnum = span.line_start - 1,
                            end_lnum = span.line_end - 1,
                            col = span.column_start - 1,
                            end_col = span.column_end - 1,
                            severity = ({
                                error = vim.diagnostic.severity.ERROR,
                                warning = vim.diagnostic.severity.WARN,
                                note = vim.diagnostic.severity.INFO,
                                help = vim.diagnostic.severity.HINT,
                            })[item.level],
                            source = 'clippy',
                            message = message,
                        })
                    end
                end

                for _, child in ipairs(item.children or {}) do
                    parse_clippy(diagnostics, file_name, child)
                end
            end

            lint.linters_by_ft = {
                javascript = { 'eslint_d' },
                javascriptreact = { 'eslint_d' },
                typescript = { 'eslint_d' },
                typescriptreact = { 'eslint_d' },
                vue = { 'eslint_d' },
                astro = { 'eslint_d' },
                svelte = { 'eslint_d' },
                rust = { 'clippy' },
            }

            lint.linters.clippy.args = {
                'clippy',
                '--workspace',
                '--all-targets',
                '--all-features',
                '--message-format=json',
                '--',
                '-D',
                'warnings',
            }
            lint.linters.clippy.ignore_exitcode = true
            lint.linters.clippy.parser = function(output, bufnr, linter_cwd)
                local diagnostics = {}
                local bufname = vim.api.nvim_buf_get_name(bufnr)
                local file_name = vim.fs.relpath(linter_cwd, bufname) or bufname

                for _, line in ipairs(#output > 0 and vim.split(output, '\n') or {}) do
                    local ok, item = pcall(vim.json.decode, line)
                    if ok and item and item.reason == 'compiler-message' then
                        parse_clippy(diagnostics, file_name, item.message)
                    end
                end

                return diagnostics
            end

            local lint_augroup = vim.api.nvim_create_augroup('lint', {
                clear = true,
            })

            vim.api.nvim_create_autocmd({
                'BufEnter',
                'BufWritePost',
                'InsertLeave',
            }, {
                group = lint_augroup,
                callback = function()
                    if vim.bo.filetype == 'rust' then
                        lint.try_lint(nil, { cwd = cargo_root(0) })
                    else
                        lint.try_lint()
                    end
                end,
            })
        end,
    },
}
