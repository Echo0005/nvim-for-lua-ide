return {
  "neovim/nvim-lspconfig",
  dependencies = { 
    "williamboman/mason.nvim", 
    "williamboman/mason-lspconfig.nvim",
    "saghen/blink.cmp", -- Aseguramos que los iconos y capacidades se pasen al LSP
  },
  config = function()
    require("mason").setup()
    require("mason-lspconfig").setup({
      ensure_installed = { "lua_ls" }
    })

    -- 1. Definimos la apariencia de las ventanas flotantes (K y Signature)
    local handlers = {
      ["textDocument/hover"] = vim.lsp.with(vim.lsp.handlers.hover, { border = "rounded" }),
      ["textDocument/signatureHelp"] = vim.lsp.with(vim.lsp.handlers.signature_help, { border = "rounded" }),
    }

    -- 2. Configuramos el servidor con la NUEVA sintaxis de Neovim 0.11

    -- Obtener capacidades de Blink
    local capabilities = require('blink.cmp').get_lsp_capabilities()

    vim.lsp.config('lua_ls', {
      capabilities = capabilities,
      handlers = handlers,
      settings = {
        Lua = {
          diagnostics = { globals = { 'love' } },
          workspace = {
            checkThirdParty = false,
            library = vim.api.nvim_get_runtime_file("", true),
          },
	  -- "Replace" pone los nombres de las variables (x, y...)
          -- "Disable" o no ponerlo suele dejar los paréntesis limpios
	  callSnippet = "Disable",
        },
      },
    })

    -- 3. Activamos el servidor
    vim.lsp.enable('lua_ls')

    -- 4. Atajos de teclado modernos
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = "Ir a definición" })
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, { desc = "Mostrar documentación" })
    vim.keymap.set('n', '<leader>d', vim.diagnostic.open_float, { desc = "Ver error actual" })
  end,
}
