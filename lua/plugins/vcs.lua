local function next_hunk_or_change()
    local gitsigns = require('gitsigns')
    if vim.wo.diff then
        vim.cmd.normal({ ']c', bang = true })
    else
        gitsigns.nav_hunk('next')
    end
end

local function prev_hunk_or_change()
    local gitsigns = require('gitsigns')
    if vim.wo.diff then
        vim.cmd.normal({ '[c', bang = true })
    else
        gitsigns.nav_hunk('prev')
    end
end

---@param all boolean? Whether to gather quickfix items from all files
local function mk_set_qflist_and_display(all)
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
            on_attach = function(bufnr)
                local gitsigns = require('gitsigns')

                local function map(mode, l, r, opts)
                    opts = opts or {}
                    opts.buffer = bufnr
                    vim.keymap.set(mode, l, r, opts)
                end

                map('n', ']c', next_hunk_or_change, { desc = 'Next changed hunk' })
                map('n', '[c', prev_hunk_or_change, { desc = 'Previous changed hunk' })
                map('n', '<leader>gs', gitsigns.stage_hunk, { desc = 'Stage current hunk' })
                map('v', '<leader>gs', function() gitsigns.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end,
                    { desc = 'Stage selected hunk' })

                map('n', '<leader>gr', gitsigns.reset_hunk, { desc = 'Reset current hunk' })
                map('v', '<leader>gr', function() gitsigns.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end,
                    { desc = 'Reset selected hunk' })

                map('n', '<leader>gp', gitsigns.preview_hunk, { desc = 'Preview current hunk' })
                map('n', '<leader>gP', gitsigns.preview_hunk_inline, { desc = 'Preview hunk inline' })
                map('n', '<leader>gS', gitsigns.stage_buffer, { desc = 'Stage buffer' })
                map('n', '<leader>gR', gitsigns.reset_buffer, { desc = 'Reset buffer' })
                map('n', '<leader>gd', function() vim.cmd('DiffviewOpen HEAD %') end, { desc = 'Diff current file' })
                map('n', '<leader>gw', gitsigns.toggle_word_diff, { desc = 'Toggle word diff' })
                map('n', '<leader>gq', mk_set_qflist_and_display(false), { desc = 'Show buffer changes' })
                map('n', '<leader>gQ', mk_set_qflist_and_display(true), { desc = 'Show repo changes' })
                map('n', '<leader>gb', function() gitsigns.blame_line { full = true } end,
                    { desc = 'Blame current line' })
                map('n', '<leader>gB', gitsigns.toggle_current_line_blame, { desc = 'Toggle line blame' })
                map('n', '<leader>gt', gitsigns.toggle_signs, { desc = 'Toggle Git signs' })
                map('n', '<leader>gh', function()
                    vim.cmd('DiffviewFileHistory %')
                    vim.cmd('DiffviewToggleFiles')
                end, { desc = 'Show file history' })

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
