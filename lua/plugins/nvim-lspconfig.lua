return {
  "neovim/nvim-lspconfig",
  opts = function(_, opts)
    opts = opts or {}
    opts.servers = opts.servers or {}

    -- tiny-inline-diagnostic renders diagnostics instead
    opts.diagnostics = opts.diagnostics or {}
    opts.diagnostics.virtual_text = false

    local tailwind_filetypes = {
      "php",
      "html",
      "css",
      "postcss",
      "blade",
      "twig",
      "javascript",
      "javascriptreact",
      "typescript",
      "typescriptreact",
    }

    opts.servers = vim.tbl_deep_extend("force", {
      tailwindcss = {
        filetypes = tailwind_filetypes,
        init_options = {
          userLanguages = {
            php = "html",
            blade = "html",
            twig = "html",
            postcss = "css",
          },
        },
      },
      twiggy_language_server = {
        filetypes = { "twig" },
      },
      antlersls = {
        filetypes = { "antlers", "html" },
        root_dir = function(bufnr, on_dir)
          on_dir(vim.fs.root(bufnr, { "composer.json", ".git" }) or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
        end,
      },
    }, opts.servers)

    return opts
  end,
}
