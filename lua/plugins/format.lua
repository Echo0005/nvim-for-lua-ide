return {
	"stevearc/conform.nvim",
	lazy = false, -- Forzamos la carga para que WhichKey vea el mapeo
	event = { "BufWritePre" }, -- Esto activa el formateo automático al guardar (:w)
	opts = {
		formatters_by_ft = {
			lua = { "stylua" }, -- Le dice a Neovim: "Si el archivo es .lua, usa StyLua"
		},
		format_on_save = {
			timeout_ms = 500,
			lsp_fallback = true,
		},
	},
	config = function(_, opts)
		require("conform").setup(opts)

		-- Creamos el atajo de teclado: Espacio + f
		vim.keymap.set("n", "<leader>f", function()
			require("conform").format({ async = true, lsp_fallback = true })
		end, { desc = "Formatear código" })
	end,
}
