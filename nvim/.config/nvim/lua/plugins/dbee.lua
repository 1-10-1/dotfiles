return {
    'kndndrj/nvim-dbee',
    dependencies = { 'MunifTanjim/nui.nvim' },
    build = function()
        require('dbee').install()
    end,
    config = function()
        require('dbee').setup {
            -- We'll feed connections via env + memory sources below.
            sources = {
                require('dbee.sources').MemorySource:new {
                    {
                        name = 'School Arch Linux Database',
                        id = 'schl-archlin-db',
                        type = 'mysql',
                        url = 'riyan:bagelgud@unix(/run/mysqld/mysqld.sock)/schoolarchdb',
                    },
                },
            },
        }
    end,
}
