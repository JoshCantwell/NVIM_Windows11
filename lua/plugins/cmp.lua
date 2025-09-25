-- Somewhere in your init.lua or plugin config
local cmp = require'cmp'


cmp.setup({
  mapping = {
    ['<Tab>'] = cmp.mapping.confirm({ select = true }),
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
  },

  -- (other settings like sources, snippet support, etc.)
})
