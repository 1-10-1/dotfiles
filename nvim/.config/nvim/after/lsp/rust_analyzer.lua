return {
    filetypes = { 'rust' },
    cmd = { 'rust-analyzer' },
    workspace_required = true,
    root_dir = function(buf, cb)
        local root = vim.fs.root(buf, { 'Cargo.toml', 'rust-project.json' })
        local out = vim.system(
            { 'cargo', 'metadata', '--no-deps', '--format-version', '1' },
            { cwd = root }
        )
            :wait()
        if out.code ~= 0 then
            return cb(root)
        end

        local ok, result = pcall(vim.json.decode, out.stdout)
        if ok and result.workspace_root then
            return cb(result.workspace_root)
        end

        return cb(root)
    end,
    settings = {
        autoformat = false,
        ['rust-analyzer'] = {
            cargo = {
                allTargets = true,
                features = 'all',
            },
            procMacro = {
                enable = true,
                ignored = {
                    leptos_macro = {
                        'component',
                        'server',
                    },
                },
            },
            checkOnSave = {
                enable = true,
                command = 'clippy',
            },
            inlayHints = {
                typeHints = { enable = true },
                parameterHints = { enable = true },
                closingBraceHints = { enable = true },
            },
            check = {
                command = 'clippy',
                ignore = { 'dead_code', 'unused_imports', 'unused_variables' },
            },
            completion = {
                addColonsToModule = true,
                snippets = {
                    custom = {
                        thread_spawn = {
                            body = 'std::thread::spawn(move || {\n    $0\n});',
                            description = 'Spawn a thread',
                        },
                    },
                },
            },
        },
    },
}
