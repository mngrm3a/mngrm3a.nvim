return {
    'nvim-treesitter/nvim-treesitter',
    event = { 'BufReadPost', 'BufNewFile' },
    build = ':TSUpdate',
    opts = {
        ensure_installed = {
            'bash',
            'nix',

            'go',
            'lua',
            'python',
            'typescript',

            'vim',
            'vimdoc',

            'markdown',
            'markdown_inline',
            'json',
            'yaml',
            'toml',
        },
        auto_install = true,
    },
    config = function(_, opts)
        require('nvim-treesitter').setup(opts)

        vim.api.nvim_create_autocmd('FileType', {
            callback = function(args)
                pcall(vim.treesitter.start, args.buf)
            end,
        })
    end,
}
