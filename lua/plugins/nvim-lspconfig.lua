return {
  "neovim/nvim-lspconfig",
  opts = {
    -- tiny-inline-diagnostic renders diagnostics instead
    diagnostics = { virtual_text = false },
    servers = {
      antlersls = {
        root_dir = function(bufnr, on_dir)
          -- Plain html only counts in Statamic projects, which ship a "please" script
          local root = vim.fs.root(bufnr, "please")
          if not root and vim.bo[bufnr].filetype == "antlers" then
            root = vim.fs.root(bufnr, { "composer.json", ".git" }) or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr))
          end
          if root then
            on_dir(root)
          end
        end,
      },
    },
  },
}
