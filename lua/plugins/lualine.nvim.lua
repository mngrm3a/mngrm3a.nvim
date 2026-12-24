local function dap_status()
    local ok, dap = pcall(require, "dap")
    if not ok then
        return ""
    end

    local session = dap.session()
    if session then
        local req_type = session.config and session.config.request or "active"
        return string.format(" %s (%sed) %s",
            string.upper(session.config.type),
            session.config.request,
            session.stopped_thread_id and "paused" or "")
    end

    return ""
end

return {
    'nvim-lualine/lualine.nvim',
    event = 'VeryLazy',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
        options = {
            theme = 'gruvbox-material'
            -- theme = function()
            --     return require('config.theme').lualine()
            -- end
        },
        sections = {
            lualine_a = { 'mode' },
            lualine_b = { 'branch', 'diff' },
            lualine_c = { dap_status, 'filename' },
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
