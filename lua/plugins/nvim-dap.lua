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
                        position = 'inline'
                    }
                },
                ---@param _ table
                ---@param keys table?
                ---@return table
                keys = function(_, keys)
                    local dapView = require('dap-view')
                    local local_keys = {
                        {
                            '<leader>dv',
                            dapView.toggle,
                            mode = 'n',
                            desc = 'Toggle view',
                        },
                        {
                            '<leader>dw',
                            function()
                                local expression = vim.fn.input('Watch: ', get_identifier_under_cursor())
                                if expression ~= '' then
                                    dapView.add_expr(expression)
                                end
                            end,
                            mode = 'n',
                            desc = 'Add watch',
                        },
                    }

                    local merged = vim.deepcopy(keys or {})
                    return vim.list_extend(merged, local_keys)
                end,
            },
        },
        ---@param _ table
        ---@param opts table
        config = function(_, opts)
            local dap = require('dap')

            -------------------------------------------------------
            -- Node + Deno: Microsoft JS Debug
            -------------------------------------------------------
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
        ---@param _ table
        ---@param keys table?
        ---@return table
        keys = function(_, keys)
            local dap = require('dap')
            local local_keys = {
                {
                    '<leader>dc',
                    dap.continue,
                    desc = 'Continue',
                },
                {
                    '<leader>ds',
                    dap.step_over,
                    desc = 'Step over',
                },
                {
                    '<leader>di',
                    dap.step_into,
                    desc = 'Step into',
                },
                {
                    '<leader>do',
                    dap.step_out,
                    desc = 'Step out',
                },
                {
                    '<leader>db',
                    dap.toggle_breakpoint,
                    desc = 'Toggle breakpoint',
                },
                {
                    '<leader>dB',
                    function()
                        dap.set_breakpoint(vim.fn.input('Condition: '))
                    end,

                    desc = 'Conditional breakpoint',
                },
                {
                    '<leader>dt',
                    dap.terminate,
                    desc = 'Terminate',
                },
            }

            local merged = vim.deepcopy(keys or {})
            return vim.list_extend(merged, local_keys)
        end,
    },
}
