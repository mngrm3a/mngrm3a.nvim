---@return string?
local function get_identifier_under_cursor()
    local node = vim.treesitter.get_node()
    if not node then return nil end

    local node_type = node:type()
    if node_type == 'identifier' or node_type == 'property_identifier' then
        return vim.treesitter.get_node_text(node, 0)
    end

    return nil
end

return {
    {
        'mfussenegger/nvim-dap',
        dependencies = {
            {
                'igorlfs/nvim-dap-view',
                opts = {
                    auto_toggle = true,
                    winbar = {
                        show = true,
                        sections = {
                            'watches',
                            'scopes',
                            'exceptions',
                            'breakpoints',
                            'threads',
                            'repl',
                        },
                    },
                    virtual_text = {
                        enabled = true,
                        position = 'inline',
                    },
                },
                keys = {
                    {
                        '<leader>dv',
                        function() require('dap-view').toggle() end,
                        mode = 'n',
                        desc = 'Toggle view',
                    },
                    {
                        '<leader>dw',
                        function()
                            local expression = vim.fn.input('Watch: ', get_identifier_under_cursor())
                            if expression ~= '' then
                                require('dap-view').add_expr(expression)
                            end
                        end,
                        mode = 'n',
                        desc = 'Add watch',
                    },
                },
            },
        },
        config = function()
            local dap = require('dap')

            dap.adapters['pwa-node'] = {
                type = 'server',
                host = 'localhost',
                port = '${port}',
                executable = {
                    command = 'js-debug',
                    args = { '${port}' },
                },
            }
        end,
        keys = {
            {
                '<leader>dc',
                function() require('dap').continue() end,
                desc = 'Continue',
            },
            {
                '<leader>ds',
                function() require('dap').step_over() end,
                desc = 'Step over',
            },
            {
                '<leader>di',
                function() require('dap').step_into() end,
                desc = 'Step into',
            },
            {
                '<leader>do',
                function() require('dap').step_out() end,
                desc = 'Step out',
            },
            {
                '<leader>db',
                function() require('dap').toggle_breakpoint() end,
                desc = 'Toggle breakpoint',
            },
            {
                '<leader>dB',
                function()
                    require('dap').set_breakpoint(vim.fn.input('Condition: '))
                end,
                desc = 'Conditional breakpoint',
            },
            {
                '<leader>dt',
                function() require('dap').terminate() end,
                desc = 'Terminate',
            },
        },
    },
}
