return {
    'MeanderingProgrammer/render-markdown.nvim',
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.nvim' },            -- if you use the mini.nvim suite
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.icons' },        -- if you use standalone mini plugins
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {},
    config = function ()
        require('render-markdown').setup({
            heading = {
                position = 'inline',
                icons = { '· ', '⁚ ', '⁝ ', '⁘ ', '⁙ ', '_ ' },
                backgrounds = {
                    'RenderMarkdownH1Bg',
                    'RenderMarkdownH1Bg',
                    'RenderMarkdownH1Bg',
                    'RenderMarkdownH1Bg',
                    'RenderMarkdownH1Bg',
                    'RenderMarkdownH1Bg',
                },
                foregrounds = {
                    'Normal',
                    'Normal',
                    'Normal',
                    'Normal',
                    'Normal',
                    'Normal',
                },
                width = 'block',
            },
            code = {
                width = 'block'
            },
            sign = {
                enabled = false
            }
        })
    end
}
