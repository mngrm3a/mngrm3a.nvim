vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data and ev.data.client_id or -1)
        if not client then return end

        if client:supports_method('textDocument/documentHighlight', ev.buf) then
            local group = vim.api.nvim_create_augroup('lsp_highlight', { clear = false })
            vim.api.nvim_clear_autocmds({ buffer = ev.buf, group = group })
            vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
                group = group,
                buffer = ev.buf,
                callback = vim.lsp.buf.document_highlight,
            })
            vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
                group = group,
                buffer = ev.buf,
                callback = vim.lsp.buf.clear_references,
            })
        end

        if client:supports_method('textDocument/codeLens', ev.buf) then
            vim.lsp.codelens.enable(true, { bufnr = ev.buf })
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
            { '<leader>lt', function() require('telescope.builtin').lsp_definitions() end, desc = 'Definitions', silent = true },
            { '<leader>lT', function() require('telescope.builtin').lsp_type_definitions() end, desc = 'Type definitions', silent = true },
            { '<leader>li', function() require('telescope.builtin').lsp_implementations() end, desc = 'Implementations', silent = true },
            { '<leader>lc', function() require('telescope.builtin').lsp_incoming_calls() end, desc = 'Incoming calls', silent = true },
            { '<leader>lC', function() require('telescope.builtin').lsp_outgoing_calls() end, desc = 'Outgoing calls', silent = true },
            { '<leader>lr', function() require('telescope.builtin').lsp_references() end, desc = 'References', silent = true },
            { '<leader>ld', vim.diagnostic.open_float, desc = 'Diagnostics', silent = true },
            { '<leader>lD', function() require('telescope.builtin').diagnostics() end, desc = 'Diagnostics (workspace)', silent = true },
            { '<leader>ln', vim.lsp.buf.rename, desc = 'Rename symbol', silent = true },
            { '<leader>la', vim.lsp.buf.code_action, desc = 'Code actions', silent = true },
            { '<leader>ls', vim.lsp.buf.signature_help, desc = 'Signature help', silent = true },
            { '<leader>ll', vim.lsp.codelens.run, desc = 'Run CodeLens', silent = true },
        },
    },
}
