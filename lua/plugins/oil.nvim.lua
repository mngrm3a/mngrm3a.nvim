return {
    'stevearc/oil.nvim',
    cmd = 'Oil',
    dependencies = {
        {
            'nvim-mini/mini.icons',
            opts = {}
        }
    },
    opts = {},
    keys = {
        { '<leader>tf', ':Oil<CR>', desc = 'Open file manager' },
    }
}
