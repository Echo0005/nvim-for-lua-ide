return {
  'saghen/blink.cmp',
  version = '*',
  opts = {
    -- Configuramos las teclas de forma explícita
    keymap = {
      -- Desactivamos el preset para evitar conflictos
      preset = 'none',
      ['<C-space>'] = { 'show', 'show_documentation', 'hide_documentation' },
      ['<C-e>'] = { 'hide' },
      
      -- ENTER: Confirma la selección
      ['<CR>'] = { 'accept', 'fallback' },

      -- TAB: Baja en la lista o confirma si prefieres
      ['<Tab>'] = { 'select_next', 'fallback' },
      ['<S-Tab>'] = { 'select_prev', 'fallback' },

      -- Opcional: Flechas también para navegar
      ['<Up>'] = { 'select_prev', 'fallback' },
      ['<Down>'] = { 'select_next', 'fallback' },
    },

    appearance = {
      use_nvim_cmp_as_default = true,
      nerd_font_variant = 'mono'
    },

    completion = {
      list = { 
        selection = { 
          preselect = true,      -- Selecciona el primero automáticamente
          auto_insert = false    -- No inserta hasta que tú confirmes
        } 
      },
      menu = { border = 'rounded' },
      documentation = { 
        auto_show = true, 
        window = { border = 'rounded' } 
      },
      accept = { auto_brackets = { enabled = true } },
    },

    signature = { 
      enabled = true,
      window = { 
	border = 'rounded',
	-- Esto ayuda a que no tape el código donde estás escribiendo
	show_documentation = true,
      }
    },

    sources = {
      default = { 'lsp', 'path', 'snippets', 'buffer' },
    },
  },
}
