return {
	"RRethy/vim-illuminate",
	config = function()
		require("illuminate").configure({
			delay = 200, -- Se ilumina tras 200ms de estar quietos
			filetypes_denylist = { "neo-tree", "TelescopePrompt" },
		})
	end,
}
