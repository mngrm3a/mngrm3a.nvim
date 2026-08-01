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
    keys = function()
        local tb = require('telescope.builtin')
        return {
            { '<leader>ff', tb.git_files,             desc = 'Search Git-tracked files' },
            {
                '<leader>fF',
                function() tb.find_files({ find_command = { 'fd', '--type', 'f', '--no-ignore' } }) end,
                desc = 'Find all files'
            },
            { '<leader>fb', tb.buffers,               desc = 'List open buffers' },
            { '<leader>fB', tb.oldfiles,              desc = 'List recent files' },
            { '<leader>fw', tb.live_grep,             desc = 'Live grep in WD' },
            { '<leader>fW', tb.grep_string,           desc = 'Search current word' },
            { '<leader>fd', tb.diagnostics,           desc = 'Buffer diagnostics' },
            { '<leader>fg', tb.git_branches,          desc = 'Git branches' },
            { '<leader>fG', tb.git_stash,             desc = 'Git stash' },
            { '<leader>fs', tb.lsp_document_symbols,  desc = 'Document symbols' },
            { '<leader>fS', tb.lsp_workspace_symbols, desc = 'Workspace symbols' },
            { '<leader>fq', tb.quickfix,              desc = 'Quickfix list' },
            { '<leader>fQ', tb.quickfixHistory,       desc = 'Quickfix history' },

            { '<leader>§r', tb.registers,             desc = 'Registers' },
            { '<leader>§k', tb.keymaps,               desc = 'Keymaps' },
            { '<leader>§m', tb.marks,                 desc = 'Marks' },
            { '<leader>§C', tb.command_history,       desc = 'Command history' },
        }
    end,
}
