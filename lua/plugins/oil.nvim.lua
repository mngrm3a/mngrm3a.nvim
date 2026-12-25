return {
    'stevearc/oil.nvim',
    lazy = false,
    dependencies = {
        {
            'nvim-mini/mini.icons',
        },
    },
    opts = {},
    init = function()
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
        { '<leader>tf', '<cmd>Oil<CR>', desc = 'Open Oil at current directory' },
        {
            '<leader>tF',
            function()
                vim.ui.input({ prompt = 'Zoxide directory: ' }, function(path)
                    if path then
                        vim.cmd('OilZ ' .. vim.fn.fnameescape(path))
                    end
                end)
            end,
            desc = 'Open Oil via zoxide',
        },
    },
}
