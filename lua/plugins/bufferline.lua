return {
	"akinsho/bufferline.nvim",
	version = "*",
	dependencies = "nvim-tree/nvim-web-devicons",
	config = function()
		require("bufferline").setup({
			options = {
				mode = "buffers", -- Usa buffers en lugar de tabs de vim
				separator_style = "slant", -- Estilo elegante inclinado
				always_show_bufferline = true,
				show_buffer_close_icons = true,
				show_close_icon = true,
				color_icons = true,
				diagnostics = "nvim_lsp", -- Muestra si un archivo tiene errores de LSP
				offsets = {
					{
						filetype = "neo-tree",
						text = "Explorador",
						text_align = "center",
						separator = true,
					},
				},
			},
		})

		-- Atajos rápidos para navegar entre pestañas
		vim.keymap.set("n", "<Tab>", "<cmd>BufferLineCycleNext<cr>", { desc = "Siguiente pestaña" })
		vim.keymap.set("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Pestaña anterior" })
		-- Cerrar el buffer actual (pestaña)
		-- Función inteligente para cerrar buffers sin cerrar Neovim
		local function smart_delete()
			local bufnr = vim.api.nvim_get_current_buf()
			local listed_bufs = vim.fn.getbufinfo({ buflisted = 1 })

			if #listed_bufs > 1 then
				-- Si hay más archivos, vamos al anterior y borramos el actual
				vim.cmd("bp")
				vim.cmd("bd " .. bufnr)
			else
				-- Si es el último, creamos uno nuevo vacío y borramos el actual
				vim.cmd("enew")
				vim.cmd("bd " .. bufnr)
			end
		end

		-- Nuevo atajo mejorado
		vim.keymap.set("n", "<leader>x", smart_delete, { desc = "Cerrar buffer (Seguro)" })
		vim.keymap.set("n", "<leader>ba", ":%bd|e#|bd#<cr>", { desc = "Cerrar todos los demás buffers" })
	end,
}
