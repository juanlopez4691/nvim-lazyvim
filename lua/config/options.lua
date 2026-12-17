-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Use default clipboard for yank/paste
vim.opt.clipboard = ""

-- Keep backups out of project dirs: drop "." so nvim uses (and creates) stdpath("state")/backup
vim.opt.backupdir:remove(".")
vim.opt.backup = true

vim.opt.listchars = {
  tab = "» ",
  trail = "·",
  nbsp = "␣",
  extends = "…",
}

vim.g.root_spec = {
  "lsp", -- use LSP workspace folders first
  { "composer.json", ".git" }, -- PHP projects
  { "package.json", ".git" }, -- JS/TS projects
  ".git", -- fallback to git root
  "cwd", -- finally current working dir
}

-- phpantom as PHP LSP
vim.g.lazyvim_php_lsp = "phpantom_lsp"

-- Enable LSP code lens
vim.lsp.codelens.enable(true)

-- Disable PERL provider
vim.g.loaded_perl_provider = 0

-- Disable Node provider
vim.g.loaded_node_provider = 0

-- Enable AI virtual text
vim.g.ai_cmp = false

-- Disable native diagnostic virtual text in favor of tiny-inline-diagnostic
vim.diagnostic.config({ virtual_text = false })

vim.g.colorscheme = "catppuccin-mocha"
