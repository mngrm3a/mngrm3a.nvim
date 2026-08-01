local palette = {
    vim = {
        dark = 'github_dark_dimmed',
        light = 'vscode',
    },
    lualine = {
        dark = 'github_dark_dimmed',
        light = 'github_light',
    }
}

local M = {}

function M.vim()
    return palette.vim[vim.o.background]
end

function M.lualine()
    return palette.lualine[vim.o.background]
end

return M
