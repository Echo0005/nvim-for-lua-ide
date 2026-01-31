return {
    'nvimdev/lspsaga.nvim',
    dependencies = {
        'nvim-treesitter/nvim-treesitter',
        'nvim-tree/nvim-web-devicons',
    },
    config = function()
        require('lspsaga').setup({
            ui = { border = 'rounded' },
            lightbulb = { enable = false }, -- Evita distracciones
        })
    end,
}
