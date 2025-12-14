return {
    cmd = { 'sqls' },
    filetypes = { 'sql', 'mysql' },
    settings = {
        sqls = {
            connections = {
                {
                    alias = 'School archlinux database',
                    driver = 'mysql',
                    dataSourceName = 'riyan:bagelgud@unix(/run/mysqld/mysqld.sock)/schoolarchdb',
                },
            },
        },
    },
}
