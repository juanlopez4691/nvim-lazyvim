return {
  "neovim/nvim-lspconfig",
  opts = {
    -- tiny-inline-diagnostic renders diagnostics instead
    diagnostics = { virtual_text = false },
    servers = {
      antlersls = {
        root_dir = function(bufnr, on_dir)
          on_dir(vim.fs.root(bufnr, { "composer.json", ".git" }) or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
        end,
      },
    },
  },
}
