return {
    'saghen/blink.cmp',
    version = '1.*',
    event = { 'InsertEnter', 'CmdlineEnter' },
    opts = {
        keymap = {
            -- see: https://cmp.saghen.dev/configuration/keymap.html#presets
            preset = 'super-tab',
            ['<C-y>'] = { 'select_and_accept', 'fallback' },
            ['<CR>'] = { 'select_and_accept', 'fallback' },
        },
        cmdline = {
            completion = { menu = { auto_show = true } },
        },
        fuzzy = { implementation = 'prefer_rust_with_warning' },
        completion = {
            keyword = { range = 'full' },
            accept = { auto_brackets = { enabled = true } },
            documentation = { auto_show = true, auto_show_delay_ms = 500 },
            ghost_text = { enabled = false },
            list = {
                selection = {
                    preselect = true,
                    auto_insert = false,
                },
            },
        },
        sources = {
            default = { 'lsp', 'path', 'snippets', 'buffer' },
        },
        signature = { enabled = true },
    },
}
