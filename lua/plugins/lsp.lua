-- ~/.config/nvim/lua/plugins/lsp.lua
return {
  -- Este é o formato correto: uma tabela de specs
  {
    "neovim/nvim-lspconfig",
    config = function()
      local lspconfig = require("lspconfig")
      
      -- Configuração básica para Python
      lspconfig.pyright.setup({})
    end,
  },
}
