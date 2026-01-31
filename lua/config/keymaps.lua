-- lua/config/keymaps.lua

-- El atajo de LÖVE 2D
--vim.keymap.set('n', '<F5>', ':w<CR>:!love.exe .<CR>', { silent = true, desc = "Ejecutar Love2D" })

-- Ajustes de Tabulación
vim.opt.shiftwidth = 2   -- Tamaño de la indentación
vim.opt.tabstop = 2      -- Tamaño visual del carácter Tab
vim.opt.expandtab = true  -- Convertir tabs en espacios (más compatible entre sistemas)
vim.opt.smartindent = true

-- Para Neo Tree, navegar entre archivos abiertos
-- Navegar entre archivos abiertos (Buffers)
vim.keymap.set('n', '<S-Tab>', ':bprev<CR>', { desc = "Anterior archivo" })
vim.keymap.set('n', '<Tab>', ':bnext<CR>', { desc = "Siguiente archivo" })

-- Set our leader keybinding to space
-- Anywhere you see <leader> in a keymapping specifies the space key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("i", "jk", "<ESC>")

-- Remove search highlights after searching
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Remove search highlights" })

-- Exit Vim's terminal mode
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- OPTIONAL: Disable arrow keys in normal mode
-- vim.keymap.set("n", "<left>", "<cmd>echo 'Use h to move!!'<CR>")
-- vim.keymap.set("n", "<right>", "<cmd>echo 'Use l to move!!'<CR>")
-- vim.keymap.set("n", "<up>", "<cmd>echo 'Use k to move!!'<CR>")
-- vim.keymap.set("n", "<down>", "<cmd>echo 'Use j to move!!'<CR>")

-- Better window navigation
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- Easily split windows
vim.keymap.set("n", "<leader>wv", ":vsplit<cr>", { desc = "[W]indow Split [V]ertical" })
vim.keymap.set("n", "<leader>wh", ":split<cr>", { desc = "[W]indow Split [H]orizontal" })

-- Stay in indent mode
vim.keymap.set("v", "<", "<gv", { desc = "Indent left in visual mode"})
vim.keymap.set("v", ">", ">gv", { desc = "Indent right in visual mode"})


