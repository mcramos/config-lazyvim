-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
require("config.debug_keys")

-- Fecha todas as notificações ativas (funciona de qualquer lugar)
vim.keymap.set("n", "<leader>un", function()
  require("snacks.notifier").hide()
end, { desc = "Dismiss All Notifications" })

-- Alternativa: usar F12 para fechar todas
vim.keymap.set("n", "<F12>", function()
  require("snacks.notifier").hide()
end, { desc = "Dismiss All Notifications" })

-- Hover que não cobre o código
vim.keymap.set("n", "K", function()
  local cursor_pos = vim.api.nvim_win_get_cursor(0)
  local win_width = vim.o.columns

  -- Calcula posição para não cobrir o código
  local opts = {
    border = "single",
    max_width = 60,
    max_height = 15,

    -- Posiciona à direita do cursor se houver espaço
    -- Ou à esquerda se não houver
    col = function()
      local col = cursor_pos[2] + 1
      if col + 60 > win_width then
        return cursor_pos[2] - 60 -- Mostra à esquerda
      end
      return col -- Mostra à direita
    end,

    row = cursor_pos[1] - 1, -- Alinha na linha do cursor

    -- Fecha ao mover o cursor
    focus = false,
    close_events = { "CursorMoved", "InsertEnter", "WinLeave" },
  }

  vim.lsp.buf.hover(opts)
end, { desc = "Hover Documentation (non-intrusive)" })
