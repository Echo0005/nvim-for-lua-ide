-- lua/config/keymaps.lua

-- El atajo de LÖVE 2D
--vim.keymap.set('n', '<F5>', ':w<CR>:!love.exe .<CR>', { silent = true, desc = "Ejecutar Love2D" })

-- Set our leader keybinding to space
-- Anywhere you see <leader> in a keymapping specifies the space key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Ajustes de Tabulación
vim.opt.shiftwidth = 2 -- Tamaño de la indentación
vim.opt.tabstop = 2 -- Tamaño visual del carácter Tab
vim.opt.expandtab = true -- Convertir tabs en espacios (más compatible entre sistemas)
vim.opt.smartindent = true

-- Para Neo Tree, navegar entre archivos abiertos
-- Navegar entre archivos abiertos (Buffers)
vim.keymap.set("n", "<S-Tab>", ":bprev<CR>", { desc = "Anterior archivo" })
vim.keymap.set("n", "<Tab>", ":bnext<CR>", { desc = "Siguiente archivo" })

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
vim.keymap.set("n", "<leader>vv", ":vsplit<cr>", { desc = "[V]entana Split [V]ertical" })
vim.keymap.set("n", "<leader>vh", ":split<cr>", { desc = "[V]entana Split [H]orizontal" })

-- Stay in indent mode
vim.keymap.set("v", "<", "<gv", { desc = "Indent left in visual mode" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right in visual mode" })

-- Copiar todo el archivo al portapapeles del sistema
vim.keymap.set("n", "<leader>ya", ":%y+<CR>", { desc = "Copiar todo el archivo al portapapeles" })

vim.keymap.set("n", "vv", "ggVG", { desc = "Seleccionar todo el texto" })

vim.keymap.set("n", "<leader>cf", function()
	local filename = vim.fn.expand("%:t")
	vim.fn.setreg("+", filename)
	print("Copiado el nombre: " .. filename)
end, { desc = "Copiar nombre del archivo" })

vim.keymap.set("n", "<leader>cr", function()
	local path = vim.fn.expand("%:.")
	vim.fn.setreg("+", path)
	print("Copiada ruta relativa: " .. path)
end, { desc = "Copiar ruta relativa" })

vim.keymap.set("n", "<leader>ca", function()
	local full_path = vim.fn.expand("%:p")
	vim.fn.setreg("+", full_path)
	print("Copiada ruta absoluta: " .. full_path)
end, { desc = "Copiar ruta absoluta" })

vim.keymap.set("n", "<leader>yaa", function()
	-- 1. Obtener el nombre del archivo (solo el nombre y extensión)
	local filename = vim.fn.expand("%:t")
	if filename == "" then
		filename = "sin-nombre"
	end

	-- 2. Obtener todas las líneas del archivo actual
	local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
	local content = table.concat(lines, "\n")

	-- 3. Juntar todo con el formato que quieres
	local final_text = filename .. "\n\n" .. content

	-- 4. Copiarlo al portapapeles del sistema
	vim.fn.setreg("+", final_text)

	print("Nombre y código copiados al portapapeles")
end, { desc = "Copiar todo el archivo con su nombre" })

vim.keymap.set("n", "<leader>w", "<cmd>write<CR>", { desc = "Guardar archivo" })
vim.keymap.set("n", "<leader>qq", ":q<CR>", { noremap = true, silent = true, desc = "Cerrar ventana actual" })
vim.keymap.set("n", "<leader>qa", ":qa<CR>", { noremap = true, silent = true, desc = "Cerrar Nvim" })

-- Copiar al portapapeles del sistema
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "Copiar seleccion al portapapeles del sistema" })
vim.keymap.set("n", "<leader>Y", [["+Y]], { desc = "Copiar línea al portapapeles del sistema" })
