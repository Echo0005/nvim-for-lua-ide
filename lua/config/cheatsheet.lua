local M = {}

function M.show_help()
	local buf = vim.api.nvim_create_buf(false, true)
	local text = {
		" 🚀 GUÍA DE SOBREVIVENCIA NEOVIM ",
		" --------------------------------",
		" [ MODOS ]",
		" i: Insertar       esc: Normal",
		" v: Visual         u: Deshacer",
		" ",
		" [ NAVEGACIÓN ]",
		" Tab: Pestaña sig   S-Tab: Ant",
		" <leader>e: Explorer",
		" ",
		" [ SELECCION DE TEXTO ]",
		" vv: Seleccionar todo el texto ",
		" ",
		" [ BUSCADOR (Telescope) ]",
		" <leader>sf: Archivos",
		" <leader>sg: Texto (Grep)",
		" <leader>sb: Buffers abiertos",
		" <leader>st: Temas visuales",
		" ",
		" [ LÖVE 2D ]",
		" F5 : Ejecutar Juego",
		" gcc: Comentar línea",
		" ",
		" [ TIP ]",
		" Presiona '?' dentro de este menú",
		" para ver TODOS los atajos de NVIM.",
	}

	vim.api.nvim_buf_set_lines(buf, 0, -1, false, text)

	-- Ventana más ancha (width 60) y alta
	local width = 45
	local height = #text + 1
	vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		width = width,
		height = height,
		col = (vim.o.columns - width) / 2,
		row = (vim.o.lines - height) / 2,
		style = "minimal",
		border = "rounded",
	})

	vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = buf })
	vim.keymap.set("n", "<esc>", "<cmd>close<cr>", { buffer = buf })
end

return M
