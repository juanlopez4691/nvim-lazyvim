return {
  "mason-org/mason.nvim",
  -- LSP servers are installed by LazyVim
  opts = {
    ensure_installed = {
      "blade-formatter",
      "php-debug-adapter",
      "phpcbf",
      "phpstan",
      "pint",
      "prettierd",
    },
  },
}
