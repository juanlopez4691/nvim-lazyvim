return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      javascript = { "prettierd", "prettier", stop_after_first = true },
      typescript = { "prettierd", "prettier", stop_after_first = true },
      typescriptreact = { "prettierd", "prettier", stop_after_first = true },
      php = { "pint", "phpcbf", "php_cs_fixer", stop_after_first = true },
      blade = { "blade-formatter" },
    },
    formatters = {
      pint = {
        -- Only use pint if pint.json exists or vendor/bin/pint exists
        condition = function(_, ctx)
          local root = vim.fs.root(ctx.buf, { "pint.json", "vendor" }) or ctx.dirname
          return vim.fn.filereadable(root .. "/pint.json") == 1 or vim.fn.filereadable(root .. "/vendor/bin/pint") == 1
        end,
      },
      phpcbf = {
        -- Only use phpcbf if vendor/bin/phpcbf exists
        condition = function(_, ctx)
          local root = vim.fs.root(ctx.buf, { "vendor" }) or ctx.dirname
          return vim.fn.filereadable(root .. "/vendor/bin/phpcbf") == 1
        end,
      },
      php_cs_fixer = {
        -- Only use php-cs-fixer if the project configures it
        cwd = function(_, ctx)
          return vim.fs.root(ctx.buf, { ".php-cs-fixer.php", ".php-cs-fixer.dist.php" })
        end,
        require_cwd = true,
      },
    },
  },
}
