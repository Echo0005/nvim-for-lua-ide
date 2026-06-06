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
			event_handlers = {
				{
					event = "file_opened",
					handler = function(file_path)
						-- 1. Forzamos a Neovim a balancear las ventanas de inmediato
						-- Esto evita que Neo-tree se mueva de lugar o se estire
						vim.cmd("wincmd =")

						-- 2. Buscamos el buffer vacío [No Name] huérfano y lo eliminamos
						local bufs = vim.api.nvim_list_bufs()
						for _, bufnr in ipairs(bufs) do
							if
								vim.api.nvim_buf_get_name(bufnr) == ""
								and vim.bo[bufnr].buftype == ""
								and vim.api.nvim_buf_line_count(bufnr) == 1
								and vim.api.nvim_buf_get_lines(bufnr, 0, 1, false)[1] == ""
								and bufnr ~= vim.api.nvim_get_current_buf() -- Salvaguarda fundamental
							then
								pcall(vim.api.nvim_buf_delete, bufnr, { force = true })
							end
						end
					end,
				},
			},
		})

		-- Atajo de teclado para abrir/cerrar el explorador
		vim.keymap.set("n", "<leader>e", ":Neotree toggle<CR>", { desc = "Abrir/Cerrar Explorador" })
	end,
}
