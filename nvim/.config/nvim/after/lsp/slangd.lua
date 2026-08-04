return {
    cmd = { '/usr/bin/slangd' },
    filetypes = { 'hlsl', 'shaderslang' },
    root_markers = { 'slangdconfig.json', '.clang-format', '.git', vim.uv.cwd() },
}
