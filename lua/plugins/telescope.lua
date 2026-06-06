return {
	"nvim-telescope/telescope.nvim",
	branch = "0.1.x",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		local builtin = require("telescope.builtin")

		require("telescope").setup({
			defaults = {
				preview = {
					treesitter = false,
				},
				mappings = {
					i = {
						["<C-j>"] = "move_selection_next",
						["<C-k>"] = "move_selection_previous",
						["<M-d>"] = "delete_buffer",
					},
				},
			},
		})

		-- Atajos de teclado (usando 's' de Search)
		vim.keymap.set("n", "<leader>sf", builtin.find_files, { desc = "Buscar archivos" })
		vim.keymap.set("n", "<leader>sg", builtin.live_grep, { desc = "Buscar texto (grep)" })
		vim.keymap.set("n", "<leader>sb", builtin.buffers, { desc = "Ver buffers" })
		vim.keymap.set("n", "<leader>sh", builtin.help_tags, { desc = "Ayuda" })
		vim.keymap.set("n", "<leader>st", builtin.colorscheme, { desc = "Temas (Preview)" })
	end,
}
