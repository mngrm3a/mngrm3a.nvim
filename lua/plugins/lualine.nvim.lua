return {
    'nvim-lualine/lualine.nvim',
    event = 'VeryLazy',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
        options = {
            theme = function()
                return require('config.theme').lualine()
            end
        },
        sections = {
            lualine_a = { 'mode' },
            lualine_b = { 'branch', 'diff' },
            lualine_c = { 'filename' },
            lualine_x = { 'searchcount', 'selectioncount', 'diagnostics' },
            lualine_y = { 'lsp_status', 'filetype', 'encoding', 'fileformat' },
            lualine_z = { 'location', 'progress' }
        },
        inactive_sections = {
            lualine_a = {},
            lualine_b = {},
            lualine_c = { 'filename' },
            lualine_x = { 'location' },
            lualine_y = {},
            lualine_z = {}
        },
        tabline = {
            lualine_a = { 'buffers' },
            lualine_z = { 'tabs' }
        },
    }
}
