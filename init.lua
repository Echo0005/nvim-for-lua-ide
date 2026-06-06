-- init.lua

-- 1. Configuraciones fundamentales (Codificación y Leader)
vim.g.mapleader = " "
vim.scriptencoding = "utf-8"
vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"

-- Color para el recuadro de Blink
vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#7dd3fc" })

-- 2. Importar módulos de configuración
require("config.options")
require("config.keymaps")

-- 3. Cargar Plugins (Lazy.nvim)
require("config.lazy")

vim.api.nvim_create_autocmd("BufReadPost", {
	callback = function()
		local bufs = vim.api.nvim_list_bufs()
		if #bufs > 1 then
			for _, bufnr in ipairs(bufs) do
				if
					vim.api.nvim_buf_get_name(bufnr) == ""
					and vim.bo[bufnr].buftype == ""
					and vim.api.nvim_buf_line_count(bufnr) == 1
					and vim.api.nvim_buf_get_lines(bufnr, 0, 1, false)[1] == ""
				then
					-- Simplemente lo hacemos invisible. Cero riesgo de cerrar Nvim.
					if vim.api.nvim_buf_is_valid(bufnr) then
						vim.bo[bufnr].buflisted = false
					end
				end
			end
		end
	end,
})
