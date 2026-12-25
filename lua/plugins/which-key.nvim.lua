return {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    opts = {
        preset = 'helix',
        spec = {
            { '<leader>t', group = 'Tools' },
            { '<leader>f', group = 'Find' },
            { '<leader>g', group = 'Git' },
            { '<leader>l', group = 'LSP' },
            { '<leader>d', group = 'Debug' },
            { '<leader>§', group = 'Vim' },
            { '<C-t>',     group = 'Tabs' },
        },
    },
    keys = {
        -- tabs
        { '<C-t>q', '<cmd>tabclose<CR>', desc = 'Close tab' },
        { '<C-t>p', '<cmd>tabprevious<CR>', desc = 'Previous tab' },
        { '<C-t>P', '<cmd>tabfirst<CR>', desc = 'First tab' },
        { '<C-t>n', '<cmd>tabnext<CR>', desc = 'Next tab' },
        { '<C-t>N', '<cmd>tablast<CR>', desc = 'Last tab' },

        -- find
        { '<leader>ff', function() require('telescope.builtin').git_files() end, desc = 'File (git)' },
        { '<leader>fF', function() require('telescope.builtin').find_files({ no_ignore = true }) end, desc = 'File (workspace)' },
        { '<leader>fB', function() require('telescope.builtin').oldfiles() end, desc = 'File (recent)' },
        { '<leader>fb', function() require('telescope.builtin').buffers() end, desc = 'Buffer' },
        { '<leader>fw', function() require('telescope.builtin').live_grep() end, desc = 'String' },
        { '<leader>fW', function() require('telescope.builtin').grep_string() end, desc = 'Word' },
        { '<leader>fg', function() require('telescope.builtin').git_branches() end, desc = 'Branch' },
        { '<leader>fG', function() require('telescope.builtin').git_stash() end, desc = 'Stash' },
        { '<leader>fs', function() require('telescope.builtin').lsp_document_symbols() end, desc = 'Symbol (document)' },
        { '<leader>fS', function() require('telescope.builtin').lsp_workspace_symbols() end, desc = 'Symbol (workspace)' },
        {
            '<leader>fd',
            function() require('telescope.builtin').diagnostics({ bufnr = vim.api.nvim_win_get_buf(0) }) end,
            desc = 'Diagnostics (buffer)',
        },
        { '<leader>fD', function() require('telescope.builtin').diagnostics() end, desc = 'Diagnostics (workspace)' },
        { '<leader>ft', '<cmd>TodoTelescope<CR>', desc = 'Todo' },

        -- vim
        { '<leader>§r', function() require('telescope.builtin').registers() end, desc = 'Registers' },
        { '<leader>§k', function() require('telescope.builtin').keymaps() end, desc = 'Keymaps' },
        { '<leader>§m', function() require('telescope.builtin').marks() end, desc = 'Marks' },
        { '<leader>§C', function() require('telescope.builtin').command_history() end, desc = 'Command history' },
    },
}
