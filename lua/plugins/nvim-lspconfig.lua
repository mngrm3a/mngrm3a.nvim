vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data and args.data.client_id or -1)
        if not client then return end

        if client:supports_method('textDocument/documentHighlight', args.buf) then
            local group = vim.api.nvim_create_augroup('lsp_highlight', { clear = false })
            vim.api.nvim_clear_autocmds({ buffer = args.buf, group = group })
            vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
                group = group,
                buffer = args.buf,
                callback = vim.lsp.buf.document_highlight,
            })
            vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
                group = group,
                buffer = args.buf,
                callback = vim.lsp.buf.clear_references,
            })
        end

        if client:supports_method('textDocument/codeLens', args.buf) then
            vim.lsp.codelens.enable(true, { bufnr = args.buf })
        end
    end,
})

return {
    {
        'neovim/nvim-lspconfig',
        event = { 'BufReadPre', 'BufNewFile' },
        dependencies = {
            'nvim-telescope/telescope.nvim',
        },
        config = function()
            vim.lsp.enable({
                'bashls',
                'nil_ls',

                'jsonls',
                'yamlls',

                'gopls',
                'basedpyright',
                -- 'oxlint',
                'biome',
                'lua_ls',

                'html',
                'ts_ls',
                'cssls',
                'tailwindcss',
            })
        end,
        keys = {
            { '<leader>lt', function() require('telescope.builtin').lsp_definitions() end,      desc = 'Definitions',             silent = true },
            { '<leader>lT', function() require('telescope.builtin').lsp_type_definitions() end, desc = 'Definitions (type)',      silent = true },
            { '<leader>li', function() require('telescope.builtin').lsp_implementations() end,  desc = 'Implementations',         silent = true },
            { '<leader>lc', function() require('telescope.builtin').lsp_incoming_calls() end,   desc = 'Calls (incoming) ',       silent = true },
            { '<leader>lC', function() require('telescope.builtin').lsp_outgoing_calls() end,   desc = 'Calls (outgoing)',        silent = true },
            { '<leader>lr', function() require('telescope.builtin').lsp_references() end,       desc = 'References',              silent = true },
            { '<leader>ld', vim.diagnostic.open_float,                                          desc = 'Diagnostics',             silent = true },
            { '<leader>lD', function() require('telescope.builtin').diagnostics() end,          desc = 'Diagnostics (workspace)', silent = true },
        },
    },
}
