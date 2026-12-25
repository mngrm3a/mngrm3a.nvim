vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data and ev.data.client_id or -1)
        if not client then return end

        ---@param mode string|string[]
        ---@param l string
        ---@param r string|function
        ---@param desc string
        ---@return nil
        local function map(mode, l, r, desc)
            local opts = { buffer = ev.buf, silent = true, desc = desc }
            vim.keymap.set(mode, l, r, opts)
        end

        local telescope = require('telescope.builtin')
        map('n', '<leader>lt', telescope.lsp_definitions, 'Definitions')
        map('n', '<leader>lT', telescope.lsp_type_definitions, 'Type definitions')
        map('n', '<leader>li', telescope.lsp_implementations, 'Implementations')
        map('n', '<leader>lc', telescope.lsp_incoming_calls, 'Incoming calls')
        map('n', '<leader>lC', telescope.lsp_outgoing_calls, 'Outgoing calls')
        map('n', '<leader>lr', telescope.lsp_references, 'References')
        map('n', '<leader>ld', vim.diagnostic.open_float, 'Diagnostics')
        map('n', '<leader>lD', telescope.diagnostics, 'Diagnostics (workspace)')
        map('n', '<leader>ln', vim.lsp.buf.rename, 'Rename symbol')
        map('n', '<leader>la', vim.lsp.buf.code_action, 'Code actions')
        map('n', '<leader>ls', vim.lsp.buf.signature_help, 'Signature help')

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
            map('n', '<leader>ll', vim.lsp.codelens.run, 'Run CodeLens')
        end
    end,
})

return {
    {
        'neovim/nvim-lspconfig',
        event = { 'BufReadPre', 'BufNewFile' },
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
    },
}
