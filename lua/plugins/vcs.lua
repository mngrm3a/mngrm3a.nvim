---@return nil
local function next_hunk_or_change()
    local gitsigns = require('gitsigns')
    if vim.wo.diff then
        vim.cmd.normal({ ']c', bang = true })
    else
        gitsigns.nav_hunk('next')
    end
end

---@return nil
local function prev_hunk_or_change()
    local gitsigns = require('gitsigns')
    if vim.wo.diff then
        vim.cmd.normal({ '[c', bang = true })
    else
        gitsigns.nav_hunk('prev')
    end
end

---@param all boolean? Whether to gather quickfix items from all files
---@return fun()
local function mk_show_changes(all)
    return function()
        require('gitsigns').setqflist(
            all and 'all' or 0,
            { use_location_list = true, open = false },
            function(err)
                if err then
                    vim.notify(vim.inspect(err), vim.log.levels.ERROR)
                    return
                end
                require('telescope.builtin').loclist()
            end)
    end
end

return {
    {
        'lewis6991/gitsigns.nvim',
        event = { 'BufReadPre', 'BufNewFile' },
        opts = {
            ---@param bufnr integer
            on_attach = function(bufnr)
                local gitsigns = require('gitsigns')

                ---@param mode string|string[]
                ---@param l string
                ---@param r string|function
                ---@param opts table?
                ---@return nil
                local function map(mode, l, r, opts)
                    opts = opts or {}
                    opts.buffer = bufnr
                    vim.keymap.set(mode, l, r, opts)
                end

                map('n', ']c', next_hunk_or_change, { desc = 'Next hunk' })
                map('n', '[c', prev_hunk_or_change, { desc = 'Previous hunk' })
                map('n', '<leader>gs', gitsigns.stage_hunk, { desc = 'Stage hunk' })
                map('v', '<leader>gs',
                    function() gitsigns.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end,
                    { desc = 'Stage hunk' })

                map('n', '<leader>gr', gitsigns.reset_hunk, { desc = 'Reset hunk' })
                map('v', '<leader>gr',
                    function() gitsigns.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end,
                    { desc = 'Reset hunk' })

                map('n', '<leader>gp', gitsigns.preview_hunk, { desc = 'Preview hunk' })
                map('n', '<leader>gP', gitsigns.preview_hunk_inline, { desc = 'Preview hunk (inline)' })
                map('n', '<leader>gS', gitsigns.stage_buffer, { desc = 'Stage buffer' })
                map('n', '<leader>gR', gitsigns.reset_buffer, { desc = 'Reset buffer' })
                map('n', '<leader>gc', mk_show_changes(false), { desc = 'Changes (buffer)' })
                map('n', '<leader>gC', mk_show_changes(true), { desc = 'Changes (workspace)' })
                map('n', '<leader>gb', function() gitsigns.blame_line { full = true } end,
                    { desc = 'Blame' })
                map('n', '<leader>gw', gitsigns.toggle_word_diff, { desc = 'Toggle diff' })
                map('n', '<leader>gB', gitsigns.toggle_current_line_blame, { desc = 'Toggle blame' })
                map('n', '<leader>gt', gitsigns.toggle_signs, { desc = 'Toggle gutter' })
                map('n', '<leader>gh', function()
                    vim.cmd('DiffviewFileHistory %')
                    vim.cmd('DiffviewToggleFiles')
                end, { desc = 'File history' })

                -- Text object
                map({ 'o', 'x' }, 'ih', gitsigns.select_hunk, { desc = 'Hunk text object' })
            end
        }
    },
    {
        'sindrets/diffview.nvim',
        cmd = { 'DiffviewOpen', 'DiffviewFileHistory' },
        opts = {
            view = {
                merge_tool = {
                    layout = 'diff3_mixed'
                }
            }
        }
    },
    {
        'NeogitOrg/neogit',
        cmd = 'Neogit',
        lazy = true,
        dependencies = {
            'sindrets/diffview.nvim',
            'nvim-telescope/telescope.nvim',
        },
        opts = {
            sections = {
                recent = {
                    folded = false,
                },
            },
        },
        keys = {
            { '<leader>tg', '<cmd>Neogit<CR>',      desc = 'Open Neogit' },
            { '<leader>tl', '<cmd>Neogit log<CR>',  desc = 'Open Neogit log' },
            { '<leader>td', '<cmd>Neogit diff<CR>', desc = 'Open Neogit diff' },
        }
    }
}
