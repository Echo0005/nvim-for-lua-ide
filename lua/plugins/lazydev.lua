return {
  {
    "folke/lazydev.nvim",
    ft = "lua", -- solo se carga en archivos .lua
    opts = {
      library = {
        -- Carga los tipos de LÖVE 2D solo cuando detecta la palabra 'love'
        { path = "love2d", words = { "love" } },
        { path = "luvit-meta/library", words = { "vim%.uv" } },
      },
    },
  },
  { "Bilal2453/luvit-meta", lazy = true }, -- Opcional: añade autocompletado para Neovim mismo
}
