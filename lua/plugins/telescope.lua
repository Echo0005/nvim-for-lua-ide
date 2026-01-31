return {
	"nvim-telescope/telescope.nvim",
	-- Cambiamos 'tag' por 'branch' para tener las últimas correcciones de Neovim 0.11
	branch = "0.1.x",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		local builtin = require("telescope.builtin")

		require("telescope").setup({
			defaults = {
				-- Esta línea ayuda a evitar el error de resaltado en algunos buffers
				preview = {
					treesitter = false, -- Desactiva TS en preview si da problemas, o déjalo en true si actualizas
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
