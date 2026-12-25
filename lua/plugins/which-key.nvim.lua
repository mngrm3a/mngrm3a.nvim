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
    keys = function()
        local telescope = require('telescope.builtin')
        return {
            -- tabs
            { '<C-t>q',     '<cmd>tabclose<CR>',                                       desc = 'Close tab' },
            { '<C-t>p',     '<cmd>tabprevious<CR>',                                    desc = 'Previous tab' },
            { '<C-t>P',     '<cmd>tabfirst<CR>',                                       desc = 'First tab' },
            { '<C-t>n',     '<cmd>tabnext<CR>',                                        desc = 'Next tab' },
            { '<C-t>N',     '<cmd>tablast<CR>',                                        desc = 'Last tab' },

            -- find
            { '<leader>ff', telescope.git_files,                                       desc = 'File (git)' },
            { '<leader>fF', function() telescope.find_files({ no_ignore = true }) end, desc = 'File (workspace)' },
            { '<leader>fB', telescope.oldfiles,                                        desc = 'File (recent)' },
            { '<leader>fb', telescope.buffers,                                         desc = 'Buffer' },
            { '<leader>fw', telescope.live_grep,                                       desc = 'String' },
            { '<leader>fW', telescope.grep_string,                                     desc = 'Word' },
            { '<leader>fg', telescope.git_branches,                                    desc = 'Branch' },
            { '<leader>fG', telescope.git_stash,                                       desc = 'Stash' },
            { '<leader>fs', telescope.lsp_document_symbols,                            desc = 'Symbol (document)' },
            { '<leader>fS', telescope.lsp_workspace_symbols,                           desc = 'Symbol (workspace)' },
            {
                '<leader>fd',
                function() telescope.diagnostics({ bufnfr = vim.api.nvim_win_get_buf(0) }) end,
                desc = 'Diagnostic (workspace)'
            },
            { '<leader>fD', telescope.diagnostics,     desc = 'Diagnostic (workspace)' },
            { '<leader>ft', ':TodoTelescope<CR>',      desc = 'Todo' },

            -- vim
            { '<leader>§r', telescope.registers,       desc = 'Registers' },
            { '<leader>§k', telescope.keymaps,         desc = 'Keymaps' },
            { '<leader>§m', telescope.marks,           desc = 'Marks' },
            { '<leader>§C', telescope.command_history, desc = 'Command history' },
        }
    end,
}
