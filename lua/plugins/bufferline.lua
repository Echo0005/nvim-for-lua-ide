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
		vim.keymap.set("n", "<leader>x", "<cmd>bdelete<cr>", { desc = "Cerrar pestaña actual" })
	end,
}
