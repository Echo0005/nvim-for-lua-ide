return {
	"numToStr/Comment.nvim",
	opts = {}, -- La configuración por defecto es perfecta
	config = function(_, opts)
		require("Comment").setup(opts)
	end,
}
