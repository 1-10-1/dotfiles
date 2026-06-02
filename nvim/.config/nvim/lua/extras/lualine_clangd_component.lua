local M = {
    text = '...',
    timer = nil,
}

local function start_job()
    local result = '' -- will hold the full output

    vim.fn.jobstart({ vim.fn.stdpath 'config' .. '/scripts/clangd_utils.py', 'query' }, {
        stdout_buffered = true,
        on_stdout = function(_, data, _)
            if data and #data > 0 then
                result = table.concat(data, '\n') -- keep raw output
                M.text = result:gsub('%s+$', '') -- trim for Lualine
            end
        end,

        on_exit = vim.schedule_wrap(function(_, code, _)
            if code == 1 then
                M.text = '' -- display nothing on error
                print(result) -- echo the script's output
            end
            require('lualine').refresh { place = { 'statusline' } }
        end),
    })
end

if M.timer then
    return
end
start_job() -- first run
M.timer = vim.loop.new_timer()
M.timer:start(
    0, -- initial delay
    2000, -- repeat every 250 ms
    vim.schedule_wrap(start_job)
)

-- 3) The function Lualine actually calls.
function M.component()
    return M.text
end

return M
