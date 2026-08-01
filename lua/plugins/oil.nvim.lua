return {
    'stevearc/oil.nvim',
    dependencies = {
        {
            'nvim-mini/mini.icons',
            opts = {}
        }
    },
    lazy = false,
    opts = {},
    keys = {
        { '<leader>tf', ':Oil<CR>', desc = 'Open file manager' },
    }
}
