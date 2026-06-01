local M = {}

function M.exclude_check_under_cursor()
    local script = vim.fn.stdpath 'config' .. '/scripts/clang_tidy_exclude.py'
    local bufnr = vim.api.nvim_get_current_buf()
    local row = vim.api.nvim_win_get_cursor(0)[1] - 1
    local diags = vim.diagnostic.get(bufnr, { lnum = row })

    -- collect clang-tidy IDs
    local checks, seen = {}, {}
    for _, d in ipairs(diags) do
        if
            (d.source == 'clangd' or d.source == 'clang-tidy')
            and type(d.code) == 'string'
            and not seen[d.code]
        then
            table.insert(checks, d.code)
            seen[d.code] = true
        end
    end
    if #checks == 0 then
        vim.notify('No clang-tidy diagnostics here', vim.log.levels.INFO)
        return
    end

    -- call the python helper
    local cmd = { script }
    vim.list_extend(cmd, checks)
    vim.fn.jobstart(cmd, {
        stdout_buffered = true,
        on_stdout = function(_, data)
            if data then
                vim.notify(table.concat(data, ''))
            end
            vim.cmd.LspRestart()
        end,
        on_stderr = function(_, data)
            if data and data[1] ~= '' then
                vim.notify(table.concat(data, ''), vim.log.levels.ERROR)
            end
        end,
    })
end

-- clang-tidy "nolint-next-line" helper -------------------------------
function M.add_nolint_nextline()
    local bufnr = vim.api.nvim_get_current_buf()
    local cur_row = vim.api.nvim_win_get_cursor(0)[1] - 1
    local diags = vim.diagnostic.get(bufnr, { lnum = cur_row })

    if #diags == 0 then
        vim.notify('No diagnostics on this line', vim.log.levels.INFO)
        return
    end

    -- Collect clang-tidy check names
    local checks, seen = {}, {}
    for _, d in ipairs(diags) do
        -- clangd embeds clang-tidy; the check name lives in d.code  :contentReference[oaicite:1]{index=1}
        if (d.source == 'clangd' or d.source == 'clang-tidy') and type(d.code) == 'string' then
            if not seen[d.code] then
                table.insert(checks, d.code)
                seen[d.code] = true
            end
        end
    end
    if #checks == 0 then
        vim.notify('No clang-tidy diagnostics here', vim.log.levels.INFO)
        return
    end

    -- Build comment
    local comment = '// NOLINTNEXTLINE'
    if #checks > 0 then
        comment = comment .. '(' .. table.concat(checks, ',') .. ')'
    end

    -- Preserve indentation of the code line we’re annotating
    local code_line = vim.api.nvim_buf_get_lines(bufnr, cur_row, cur_row + 1, false)[1]
    local indent = code_line:match '^%s*' or ''

    vim.api.nvim_buf_set_lines(bufnr, cur_row, cur_row, false, { indent .. comment })
end

return M
