return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons", -- Iconos de archivos
    "MunifTanjim/nui.nvim",
  },
  config = function()
    require("neo-tree").setup({
      close_if_last_window = true, -- Se cierra si es lo único que queda abierto
      window = {
        width = 30,
        mappings = {
          ["<space>"] = "none", -- Desactiva el espacio para que no choque con tu leader
        },
      },
      filesystem = {
        filtered_items = {
          visible = true, -- Muestra archivos ocultos (como .luarc.json)
          hide_dotfiles = false,
          hide_gitignored = false,
        },
        follow_current_file = { enabled = true }, -- Enfoca el archivo que tienes abierto
      },
    })

    -- Atajo de teclado para abrir/cerrar el explorador
    vim.keymap.set('n', '<leader>e', ':Neotree toggle<CR>', { desc = "Abrir/Cerrar Explorador" })
  end
}
