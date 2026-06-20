-- Importa os utilitários de debug
local debug_utils = require("config.debug")

-- F5: Menu inteligente (funciona de qualquer lugar)
vim.keymap.set("n", "<F5>", function()
  local dap = require("dap")

  -- Se já tem sessão ativa, continua
  if dap.session() then
    dap.continue()
    return
  end

  -- Detecta se é projeto Django
  if debug_utils.is_django_project() then
    -- Mostra menu com opções
    debug_utils.show_debug_menu()
  else
    -- Não é Django, tenta debugar arquivo atual
    local current_file = vim.fn.expand("%:p")
    if current_file ~= "" and current_file:match("%.py$") then
      debug_utils.debug_current_file()
    else
      -- Se não tem arquivo Python, oferece pra selecionar
      debug_utils.select_and_debug_file()
    end
  end
end, { desc = "Smart Debug: Start" })

-- Mantém os outros atalhos
vim.keymap.set("n", "<F9>", function()
  require("dap").toggle_breakpoint()
end, { desc = "Debug: Toggle breakpoint" })

vim.keymap.set("n", "<F10>", function()
  require("dap").step_over()
end, { desc = "Debug: Step over" })

vim.keymap.set("n", "<F11>", function()
  require("dap").step_into()
end, { desc = "Debug: Step into" })

vim.keymap.set("n", "<S-F11>", function()
  require("dap").step_out()
end, { desc = "Debug: Step out" })

vim.keymap.set("n", "<S-F5>", function()
  require("dap").terminate()
end, { desc = "Debug: Stop" })

vim.keymap.set("n", "<F12>", function()
  require("dapui").toggle()
end, { desc = "Debug: Toggle UI" })
