return {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    opts = {
        preset = 'helix',
        spec = {
            { '<leader>t', group = 'Launch' },
            { '<leader>f', group = 'Find' },
            { '<leader>g', group = 'Git' },
            { '<leader>l', group = 'List' },
            { '<leader>d', group = 'Debug' },
            { '<leader>§', group = 'Vim' },
            { '<C-t>',     group = 'Tabs' },
            { 'gr',        group = 'LSP' },
        },
    },
    init = function()
        -- remove unwanted default keys
        vim.defer_fn(function()
            for _, key in ipairs({ 'i', 'r', 't' }) do
                pcall(vim.keymap.del, 'n', 'gr' .. key)
            end
        end, 50)
    end,
    keys = {
        -- tabs
        { '<C-t>q', '<cmd>tabclose<CR>',     desc = 'Close tab' },
        { '<C-t>p', '<cmd>tabprevious<CR>',  desc = 'Previous tab' },
        { '<C-t>P', '<cmd>tabfirst<CR>',     desc = 'First tab' },
        { '<C-t>n', '<cmd>tabnext<CR>',      desc = 'Next tab' },
        { '<C-t>N', '<cmd>tablast<CR>',      desc = 'Last tab' },

        -- remap to add descriptions
        { "gra",    vim.lsp.buf.code_action, desc = "Code Action" },
        { "grx",    vim.lsp.codelens.run,    desc = "Code Lens" },
        { "grn",    vim.lsp.buf.rename,      desc = "Rename" },
    },
}
