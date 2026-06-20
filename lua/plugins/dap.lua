return {
  {
    "mfussenegger/nvim-dap",
    opts = {
      configurations = {
        python = {
          -- 1. Debug script Python simples (arquivo atual)
          {
            type = "python",
            request = "launch",
            name = "Launch Current Python File",
            program = "${file}",
            pythonPath = function()
              -- Detecta ambiente virtual automaticamente
              local cwd = vim.fn.getcwd()
              local venv = vim.fn.findfile("venv/bin/python", cwd .. ";")
              if venv == "" then
                venv = vim.fn.findfile(".venv/bin/python", cwd .. ";")
              end
              if venv == "" then
                return "/usr/bin/python3"
              end
              return venv
            end,
            console = "integratedTerminal",
            justMyCode = false, -- Permite debugar código de bibliotecas
          },

          -- 2. Debug com argumentos de linha de comando
          {
            type = "python",
            request = "launch",
            name = "Launch with Args",
            program = "${file}",
            args = function()
              local args_string = vim.fn.input("Arguments: ")
              return vim.split(args_string, " ")
            end,
            pythonPath = "/usr/bin/python3",
            console = "integratedTerminal",
          },

          -- 3. Debug de módulo Python (ex: python -m modulo)
          {
            type = "python",
            request = "launch",
            name = "Launch Python Module",
            module = function()
              return vim.fn.input("Module name: ")
            end,
            pythonPath = "/usr/bin/python3",
            console = "integratedTerminal",
          },

          -- 4. Debug Django (attach)
          {
            type = "python",
            request = "attach",
            name = "Attach to Django",
            port = 5678,
            host = "localhost",
            pathMappings = {
              {
                localRoot = vim.fn.getcwd(),
                remoteRoot = vim.fn.getcwd(), -- Para projetos locais
                -- remoteRoot = "/app",  -- Para Docker
              },
            },
          },

          -- 5. Debug remoto genérico
          {
            type = "python",
            request = "attach",
            name = "Attach to Remote",
            port = function()
              return tonumber(vim.fn.input("Port: ", "5678"))
            end,
            host = function()
              return vim.fn.input("Host: ", "localhost")
            end,
            pathMappings = {
              {
                localRoot = vim.fn.getcwd(),
                remoteRoot = vim.fn.getcwd(),
              },
            },
          },
        },
      },
    },
  },

  -- Configuração adicional para Python (opcional)
  {
    "mfussenegger/nvim-dap-python",
    ft = "python",
    dependencies = {
      "mfussenegger/nvim-dap",
    },
    config = function()
      local dap_python = require("dap-python")
      -- Detecta o caminho do python automaticamente
      local python_path = vim.fn.exepath("python3") or "/usr/bin/python3"
      dap_python.setup(python_path)
    end,
  },
}
