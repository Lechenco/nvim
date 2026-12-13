return {
    'smlx/nocte',
	lazy = false, -- make sure we load this during startup if it is your main colorscheme
	priority = 1000, -- make sure to load this before all the other start plugins
    config = function()
        vim.cmd.colorscheme('nocte')

        -- Custom colors 
        vim.api.nvim_set_hl(0, 'Directory', { ctermfg = 5 })
        vim.api.nvim_set_hl(0, 'Folded', { ctermfg = 15, ctermbg = 5 })
        vim.api.nvim_set_hl(0, 'TabLineSel', { ctermfg = 15, ctermbg = 5 })
        vim.api.nvim_set_hl(0, 'CursorLine', { ctermfg = 15, ctermbg = 5 })
        vim.api.nvim_set_hl(0, 'ColorColumn', { ctermfg = 15, ctermbg = 11 })
        vim.api.nvim_set_hl(0, 'Type', { ctermfg = 3 })
        vim.api.nvim_set_hl(0, 'Statement', { ctermfg = 6 })
        vim.api.nvim_set_hl(0, 'LineNr', { ctermfg = 7 })
        vim.api.nvim_set_hl(0, 'Boolean', { ctermfg = 10 })
        vim.api.nvim_set_hl(0, 'Function', { ctermfg = 6 })
        vim.api.nvim_set_hl(0, 'Number', { ctermfg = 10 })
        vim.api.nvim_set_hl(0, 'Pmenu', { ctermfg = 0 }) -- options menu
        vim.api.nvim_set_hl(0, 'PmenuSel', { ctermfg = 15, ctermbg = 5 }) -- options menu selected
        vim.api.nvim_set_hl(0, 'Visual', { ctermfg = 15, ctermbg = 8 })
        vim.api.nvim_set_hl(0, 'IncSearch', { ctermfg = 15, ctermbg = 8 })
        vim.api.nvim_set_hl(0, 'Normal', { ctermfg = 0 })
        vim.api.nvim_set_hl(0, 'Identifier', { ctermfg = 8 })
        vim.api.nvim_set_hl(0, 'VertSplit', { link = 'NonText' })

        vim.api.nvim_set_hl(0, 'TelescopeSelection', { ctermfg = 15 , ctermbg = 5 })

        -- Render Markdwon --
        vim.api.nvim_set_hl(0, 'RenderMarkdownH1Bg', { ctermbg = 15, ctermfg = 3 })
        vim.api.nvim_set_hl(0, 'RenderMarkdownCode', { ctermbg = 15 })


        -- GitSigns --
        vim.api.nvim_set_hl(0, 'DiffAdd', { ctermbg = 10, ctermfg = 15 })
        vim.api.nvim_set_hl(0, 'DiffChange', { ctermbg = 11, ctermfg = 15 })
        vim.api.nvim_set_hl(0, 'DiffDelete', { ctermbg = 9, ctermfg = 15 })
        vim.api.nvim_set_hl(0, 'DiffText', { ctermbg = 11, ctermfg = 15 })
    end,
}
