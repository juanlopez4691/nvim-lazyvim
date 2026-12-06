return {
  "neovim/nvim-lspconfig",
  opts = function(_, opts)
    opts = opts or {}
    opts.servers = opts.servers or {}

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
      vtsls = {
        filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
      },
      lua_ls = {
        settings = {
          Lua = {
            diagnostics = {
              globals = { "vim", "LazyVim" },
            },
            runtime = {
              version = "LuaJIT",
              path = vim.split(package.path, ";"),
            },
            workspace = {
              library = {
                [vim.fn.expand("$VIMRUNTIME/lua")] = true,
                [vim.fn.expand("$VIMRUNTIME/lua/vim/lsp")] = true,
              },
            },
          },
        },
      },
      antlersls = {
        filetypes = { "antlers", "html" },
        root_dir = function(bufnr, on_dir)
          on_dir(vim.fs.root(bufnr, { "composer.json", ".git" }) or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
        end,
      },
      marksman = {
        filetypes = { "markdown" },
      },
    }, opts.servers)

    return opts
  end,
}
