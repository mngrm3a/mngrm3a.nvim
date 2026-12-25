return {
    'nvim-telescope/telescope.nvim',
    dependencies = {
        'nvim-lua/plenary.nvim',
        {
            'nvim-telescope/telescope-fzf-native.nvim',
            build = 'make',
        },
        'nvim-telescope/telescope-ui-select.nvim',
        -- owned and configured by noice.nvim; required only for Telescope's notify extension.
        -- 'rcarriga/nvim-notify',
    },
    opts = {
        defaults = {
            layout_strategy = 'vertical',
            layout_config = { width = 0.95, height = 0.95 },
        },
    },
    cmd = 'Telescope',
    config = function(_, opts)
        local telescope = require('telescope')
        opts.extensions = {
            ['ui-select'] = require('telescope.themes').get_dropdown {},
        }
        telescope.setup(opts)
        for _, extension in ipairs({ 'fzf', 'ui-select', 'notify' }) do
            telescope.load_extension(extension)
        end
    end,
    keys = {
        -- find
        { '<leader>ff', function() require('telescope.builtin').git_files() end,                      desc = 'File (git)' },
        { '<leader>fF', function() require('telescope.builtin').find_files({ no_ignore = true }) end, desc = 'File (workspace)' },
        { '<leader>fB', function() require('telescope.builtin').oldfiles() end,                       desc = 'File (recent)' },
        { '<leader>fb', function() require('telescope.builtin').buffers() end,                        desc = 'Buffer' },
        { '<leader>fw', function() require('telescope.builtin').live_grep() end,                      desc = 'String' },
        { '<leader>fW', function() require('telescope.builtin').grep_string() end,                    desc = 'Word' },
        { '<leader>fg', function() require('telescope.builtin').git_branches() end,                   desc = 'Branch' },
        { '<leader>fG', function() require('telescope.builtin').git_stash() end,                      desc = 'Stash' },
        { '<leader>fs', function() require('telescope.builtin').lsp_document_symbols() end,           desc = 'Symbol (document)' },
        { '<leader>fS', function() require('telescope.builtin').lsp_workspace_symbols() end,          desc = 'Symbol (workspace)' },
        { '<leader>fl', function() require('telescope.builtin').loclist() end,                        desc = 'Location' },
        { '<leader>fq', function() require('telescope.builtin').quickfix() end,                       desc = 'Quickfix' },
        { '<leader>fQ', function() require('telescope.builtin').quickfixhistory() end,                desc = 'Quickfix history' },
        {
            '<leader>fd',
            function() require('telescope.builtin').diagnostics({ bufnr = vim.api.nvim_win_get_buf(0) }) end,
            desc = 'Diagnostics (buffer)',
        },
        { '<leader>fD', function() require('telescope.builtin').diagnostics() end,     desc = 'Diagnostics (workspace)' },
        { '<leader>ft', '<cmd>TodoTelescope<CR>',                                      desc = 'Todo' },

        -- vim
        { '<leader>§r', function() require('telescope.builtin').registers() end,       desc = 'Registers' },
        { '<leader>§k', function() require('telescope.builtin').keymaps() end,         desc = 'Keymaps' },
        { '<leader>§m', function() require('telescope.builtin').marks() end,           desc = 'Marks' },
        { '<leader>§C', function() require('telescope.builtin').command_history() end, desc = 'Command history' },
    },
}
