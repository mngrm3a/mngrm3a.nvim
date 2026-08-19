return {
    'stevearc/oil.nvim',
    cmd = { 'Oil', 'OilZ' },
    dependencies = {
        {
            'nvim-mini/mini.icons',
            opts = {}
        }
    },
    opts = {},
    config = function(_, opts)
        require('oil').setup(opts)

        vim.api.nvim_create_user_command('OilZ', function(opts)
            local path = vim.fn.system({
                'zoxide',
                'query',
                opts.args,
            }):gsub('\n$', '')

            require('oil').open(path)
        end, { nargs = 1 })
    end,
    keys = {
        { '<leader>tf', ':Oil<CR>', desc = 'Open Oil at current directory' },
        { '<leader>tF', ':OilZ ',   desc = 'Open Oil via zoxide' },
    }
}
