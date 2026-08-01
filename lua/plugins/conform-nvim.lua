return {
    'stevearc/conform.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {
        default_format_opts = {
            lsp_format = 'prefer',
            timeout_ms = 500,
        },
        formatters_by_ft = {
            go = { 'goimports', 'gofmt' },
            python = { 'ruff_format' },
            typescript = { 'prettier' },
            javascript = { 'prettier' },
            typescriptreact = { 'prettier' },
            javascriptreact = { 'prettier' },
            json = { 'prettier' },
            css = { 'prettier' },
            html = { 'prettier' },
        },
        format_on_save = {
            timeout_ms = 500,
            lsp_format = 'prefer',
        },
    },
    keys = {
        {
            '<leader>lf',
            function()
                require('conform').format({ async = true }, nil)
            end,
            desc = 'Format'
        },
    }
}
