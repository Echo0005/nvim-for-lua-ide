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
