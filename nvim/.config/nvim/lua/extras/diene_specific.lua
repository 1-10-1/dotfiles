local function diene_path(...)
    local root = vim.fn.systemlist('git rev-parse --show-toplevel')[1]

    if vim.v.shell_error ~= 0 or root == nil or root == '' then
        root = vim.fn.getcwd()
    end

    return vim.fs.joinpath(root, ...)
end

vim.api.nvim_create_user_command('DieneTabs', function()
    local tabs = {
        {
            dir = diene_path('crates', 'engine-core'),
            file = diene_path('crates', 'engine-core', 'src', 'lib.rs'),
        },
        {
            dir = diene_path('crates', 'engine-renderer-vulkan'),
            file = diene_path('crates', 'engine-renderer-vulkan', 'src', 'lib.rs'),
        },
        {
            dir = diene_path('crates', 'sandbox'),
            file = diene_path('crates', 'sandbox', 'src', 'main.rs'),
        },
    }

    for _, tab in ipairs(tabs) do
        vim.cmd('tabnew ' .. vim.fn.fnameescape(tab.file))
        vim.cmd('tcd ' .. vim.fn.fnameescape(tab.dir))
    end
end, {})
