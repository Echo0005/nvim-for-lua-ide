local cheatsheet = require("config.cheatsheet")

return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		preset = "modern",
		spec = {
			-- ACCIONES DIRECTAS (Un solo toque)
			{ "vv", desc = "Seleccionar todo el texto", icon = "󰒆 " },
			{ "<leader>f", desc = "Formatear código", icon = "󰉼 " },
			{ "<leader>e", desc = "Explorador Neo-tree", icon = "󰙅 " },
			{ "<leader>a", desc = "Harpoon: Agregar archivo", icon = "󱘎 " },
			{ "<leader>d", desc = "LSP: Ver diagnóstico", icon = "󱖫 " },
			{ "<leader>x", desc = "Cerrar pestaña", icon = "󰅖 " },
			{ "gc", desc = "Comentar línea/bloque", icon = "󱆈 " },
			{
				"<leader>?",
				function()
					cheatsheet.show_help()
				end,
				desc = "Guía rápida de ayuda",
			},

			-- GRUPOS (Sub-menús que abren más opciones)
			{ "<leader>h", group = "Harpoon", icon = "󰀱 " },
			{ "<leader>l", group = "LSP", icon = "󰒋 " },
			{ "<leader>t", group = "Terminal", icon = " " },

			-- OCULTAR (Teclas que funcionan pero no queremos ver en la lista)
			{ "<leader>1", hidden = true },
			{ "<leader>2", hidden = true },
			{ "<leader>3", hidden = true },
			{ "<leader>4", hidden = true },

			-- Telescope
			{ "<leader>s", group = "Search (Buscar)", icon = " " },
			{ "<leader>sf", desc = "Archivos", icon = "󰈞 " },
			{ "<leader>sg", desc = "Texto (Grep)", icon = "󱎸 " },
			{ "<leader>st", desc = "Temas Visuales", icon = " " },
		},
		win = {
			border = "rounded",
			padding = { 1, 2 },
		},
	},
	config = function(_, opts)
		local wk = require("which-key")
		wk.setup(opts)

		-- Registramos las etiquetas de los sub-menús de Harpoon
		wk.add({
			{ "<leader>h1", desc = "Archivo 1" },
			{ "<leader>h2", desc = "Archivo 2" },
			{ "<leader>h3", desc = "Archivo 3" },
			{ "<leader>h4", desc = "Archivo 4" },
			{ "<leader>hp", desc = "Anterior (Harpoon)" },
			{ "<leader>hn", desc = "Siguiente (Harpoon)" },
		})
	end,
}
