return {
	"lukas-reineke/indent-blankline.nvim",
	main = "ibl",
	opts = {
		indent = {
			char = "▎", -- Una línea fina y elegante
		},
		scope = {
			enabled = true, -- Resalta la línea del bloque donde estás parado
			show_start = false,
		},
	},
}
