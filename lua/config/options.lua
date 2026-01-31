-- lua/config/options.lua

-- Estética
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.termguicolors = true

-- Fix para el Shell (PowerShell en Windows)
if vim.fn.has("win32") == 1 then
	vim.opt.shell = "powershell.exe"
	vim.opt.shellcmdflag =
		"-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.Encoding]::UTF8;"
	vim.opt.shellquote = ""
	vim.opt.shellxquote = ""
end

-- Guardar el historial de "deshacer" en un archivo
vim.opt.undofile = true
-- Definir dónde se guardan (para que no ensucien tus carpetas de proyecto)
vim.opt.undodir = vim.fn.stdpath("data") .. "/undo"
