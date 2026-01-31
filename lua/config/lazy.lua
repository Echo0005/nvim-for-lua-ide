-- lua/config/lazy.lua

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({

  spec = {
    -- Esto le dice a Lazy que busque en la carpeta 'lua/plugins' 
    -- y cargue cada archivo .lua como un plugin
    { import = "plugins" },
  },

  install = { colorscheme = { "nightfly" } },
  
})
