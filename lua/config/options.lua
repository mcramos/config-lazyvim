-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--
-- Force diagnostics to show dynamically at the end of the error line
vim.diagnostic.config({
  virtual_text = {
    prefix = "■", -- Could be 'icons', '▎', or a custom character
    source = "always",
  },
  signs = true,
  underline = true,
  update_in_insert = false, -- Change to 'true' if you want live updates while typing
})
vim.opt.autowrite = true
