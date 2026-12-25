return {
    'nvim-telescope/telescope.nvim',
    dependencies = {
        'nvim-lua/plenary.nvim',
        {
            'nvim-telescope/telescope-fzf-native.nvim',
            build = 'make'
        },
        'nvim-telescope/telescope-ui-select.nvim',
    },
    opts = {
        defaults = {
            layout_strategy = 'vertical',
            layout_config = { width = 0.95, height = 0.95 },
        },
        extensions = {
            ['ui-select'] = {
                require('telescope.themes').get_dropdown {}
            }
        }
    },
    cmd = 'Telescope',
    config = function(_, opts)
        local telescope = require('telescope')
        telescope.setup(opts)
        for _, extension in ipairs({ 'fzf', 'ui-select', 'notify' }) do
            telescope.load_extension(extension)
        end
    end,
}
