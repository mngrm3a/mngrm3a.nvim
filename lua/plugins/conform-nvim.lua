return {
    'stevearc/conform.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {
        default_format_opts = {
            lsp_format = 'fallback',
            timeout_ms = 500,
        },
        formatters_by_ft = {
            go = { 'goimports', 'gofmt' },
            python = { 'ruff_format' },
            javascript = { 'biome', 'biome-organize-imports' },
            javascriptreact = { 'biome', 'biome-organize-imports' },
            typescript = { 'biome', 'biome-organize-imports' },
            typescriptreact = { 'biome', 'biome-organize-imports' },
            json = { 'biome', 'prettier', stop_after_first = true },
            css = { 'biome', 'prettier', stop_after_first = true },
            html = { 'biome', 'prettier', stop_after_first = true },
        },
        format_on_save = {
            timeout_ms = 500,
            lsp_format = 'fallback',
        },
    },
    keys = {
        {
            '<leader>lf',
            function()
                require('conform').format({ async = true })
            end,
            mode = { 'n', 'v' },
            desc = 'Format',
        },
    },
}
