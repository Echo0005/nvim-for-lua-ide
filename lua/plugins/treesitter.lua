return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  event = { "BufReadPost", "BufNewFile" }, -- Carga el plugin solo al abrir un archivo
  config = function()
    -- En versiones nuevas, a veces es necesario usar pcall para evitar que el error bloquee nvim
    local status, configs = pcall(require, "nvim-treesitter.configs")
    if not status then
        return
    end

    configs.setup({
      ensure_installed = { "lua", "vim", "vimdoc" },
      highlight = { enable = true },
      indent = { enable = true },
    })
  end,
}
