return {
  "mason-org/mason.nvim",
  opts = function(_, opts)
    -- LSP servers are installed by LazyVim
    vim.list_extend(opts.ensure_installed, {
      "blade-formatter",
      "php-debug-adapter",
      "phpcbf",
      "phpstan",
      "pint",
      "prettierd",
    })

    -- Added by the twig extra; nvim-lint uses twig-cs-fixer instead
    opts.ensure_installed = vim.tbl_filter(function(tool)
      return tool ~= "twigcs"
    end, opts.ensure_installed)
  end,
}
