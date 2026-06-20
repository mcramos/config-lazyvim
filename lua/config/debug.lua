local M = {}

-- Detecta se está em um projeto Django
function M.is_django_project()
  local cwd = vim.fn.getcwd()
  -- Procura por manage.py no diretório atual ou em subdiretórios
  local manage_py = vim.fn.findfile("manage.py", cwd .. "/..;")
  return manage_py ~= ""
end

-- Obtém todos os arquivos Python do projeto (opcional)
function M.get_python_files()
  local files = {}
  local handle = io.popen("find . -name '*.py' -type f 2>/dev/null | head -20")
  if handle then
    for file in handle:lines() do
      table.insert(files, file)
    end
    handle:close()
  end
  return files
end

-- Menu de seleção usando vim.ui.select
function M.show_debug_menu()
  local dap = require("dap")

  local options = {
    "Debug Current File",
    "Debug Django Project (attach)",
  }

  -- Adiciona opção de selecionar arquivo específico se houver muitos
  local python_files = M.get_python_files()
  if #python_files > 0 then
    table.insert(options, "Select Python File to Debug")
  end

  vim.ui.select(options, {
    prompt = "Select debug mode:",
    format_item = function(item)
      return item
    end,
  }, function(choice)
    if not choice then
      return
    elseif choice == "Debug Current File" then
      M.debug_current_file()
    elseif choice == "Debug Django Project (attach)" then
      M.debug_django_attach()
    elseif choice == "Select Python File to Debug" then
      M.select_and_debug_file()
    end
  end)
end

-- Debug do arquivo atual (qualquer buffer que tenha foco)
function M.debug_current_file()
  local dap = require("dap")
  local current_file = vim.fn.expand("%:p")

  -- Se não há arquivo aberto, pergunta qual arquivo debugar
  if current_file == "" then
    M.select_and_debug_file()
    return
  end

  -- Verifica se é Python
  if not current_file:match("%.py$") then
    vim.notify("Current file is not Python. Please select a Python file.", vim.log.levels.WARN)
    M.select_and_debug_file()
    return
  end

  local config = {
    type = "python",
    request = "launch",
    name = "Launch Current File",
    program = current_file,
    pythonPath = "/usr/bin/python3",
    console = "integratedTerminal",
    justMyCode = false,
  }
  dap.run(config)
  vim.notify("Debugging: " .. vim.fn.fnamemodify(current_file, ":t"), vim.log.levels.INFO)
end

-- Debug Django (attach mode)
function M.debug_django_attach()
  local dap = require("dap")

  -- Verifica se o servidor Django está rodando
  local handle = io.popen("lsof -i :5678 2>/dev/null")
  local result = handle:read("*a")
  handle:close()

  if result == "" then
    vim.notify(
      "Django debugger not running! Start with:\npython -m debugpy --listen 5678 manage.py runserver",
      vim.log.levels.WARN,
      { title = "Django Debug" }
    )
  end

  local config = {
    type = "python",
    request = "attach",
    name = "Attach to Django",
    port = 5678,
    host = "localhost",
    pathMappings = {
      {
        localRoot = vim.fn.getcwd(),
        remoteRoot = vim.fn.getcwd(),
      },
    },
  }
  dap.run(config)
  vim.notify("Attaching to Django on port 5678...", vim.log.levels.INFO)
end

-- Selecionar e debugar um arquivo específico
function M.select_and_debug_file()
  local dap = require("dap")
  local files = M.get_python_files()

  if #files == 0 then
    vim.notify("No Python files found in project", vim.log.levels.ERROR)
    return
  end

  vim.ui.select(files, {
    prompt = "Select Python file to debug:",
    format_item = function(item)
      return item
    end,
  }, function(choice)
    if choice then
      local config = {
        type = "python",
        request = "launch",
        name = "Launch Selected File",
        program = vim.fn.getcwd() .. "/" .. choice,
        pythonPath = "/usr/bin/python3",
        console = "integratedTerminal",
        justMyCode = false,
      }
      dap.run(config)
      vim.notify("Debugging: " .. choice, vim.log.levels.INFO)
    end
  end)
end

return M
