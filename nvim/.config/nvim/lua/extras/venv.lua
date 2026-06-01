---@class Module
local M = {}

---@type string
local ORIGINAL_PATH = vim.fn.getenv 'PATH' or ''

--- The current virtual environment path, or nil if none is set.
---@type string|nil
M.cur_env = nil

--- Find the virtual environment directory.
---@return string|nil # The path to the virtual environment, or nil if not found.
local function find_env()
    ---@type string|nil
    local root = vim.fs.root(0, { 'Pipfile', 'pyproject.toml' })
    if not root then
        return nil
    end
    ---@type string
    local path = root .. '/.venv'

    local stat = vim.loop.fs_stat(path)
    if stat then
        return path
    end
    return nil
end

--- Set the virtual environment for the current project.
function M.setup()
    ---@type string|nil
    local virtual_env = find_env()

    if not virtual_env then
        return
    end

    if M.cur_env ~= virtual_env then
        M.cur_env = virtual_env
    else
        return
    end

    vim.fn.setenv('PATH', virtual_env .. '/bin:' .. ORIGINAL_PATH)
    vim.fn.setenv('VIRTUAL_ENV', virtual_env)
end

return M
-- vim: fdm=marker fdl=0
