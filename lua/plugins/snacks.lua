-- Arquivo: ~/.config/nvim/lua/plugins/snacks.lua
-- Arquivo: ~/.config/nvim/lua/plugins/snacks.lua
return {
  {
    "folke/snacks.nvim",
    opts = {
      notifier = {
        -- Tempo em ms. 0 = nunca some
        timeout = 5000,

        -- Configurações por nível de importância
        level = vim.log.levels.INFO, -- nível mínimo a mostrar

        -- Estilo da janela de notificações
        style = "compact", -- ou "fancy", "minimal"

        -- Mostrar ícones
        icons = {
          error = " ",
          warn = " ",
          info = " ",
          debug = " ",
          trace = " ",
        },
      },
    },
  },
}
