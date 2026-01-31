return {
  'akinsho/toggleterm.nvim',
  version = "*",
  config = function()
    -- Atajos para navegar DENTRO de la terminal
function _G.set_terminal_keymaps()
  local opts = {buffer = 0}
  vim.keymap.set('t', '<esc>', [[<C-\><C-n>]], opts) -- Esc para modo Normal en terminal
  vim.keymap.set('t', '<C-h>', [[<C-\><C-n><C-W>h]], opts)
  vim.keymap.set('t', '<C-j>', [[<C-\><C-n><C-W>j]], opts)
  vim.keymap.set('t', '<C-k>', [[<C-\><C-n><C-W>k]], opts)
  vim.keymap.set('t', '<C-l>', [[<C-\><C-n><C-W>l]], opts)
end

-- Solo aplicar estos mapeos cuando se abra la terminal
vim.cmd('autocmd! TermOpen term://* lua set_terminal_keymaps()')
    require("toggleterm").setup({
      size = 20,
      open_mapping = [[<C-\>]], -- Ctrl + \ para abrir/cerrar
      direction = 'float',      -- Ventana flotante (muy estético)
      float_opts = { border = 'rounded' },
    })

    -- Atajo para ejecutar LÖVE 2D rápidamente
    -- Asumimos que "love" está en tu PATH de Windows
    vim.keymap.set('n', '<F5>', ':TermExec cmd="love ."<CR>', { desc = "Ejecutar LÖVE" })
  end
}
