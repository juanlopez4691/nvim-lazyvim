local keymap = vim.keymap

-- ponytail: copy of LazyVim 16.1.0's normal-mode <Esc>; delete this file once LazyVim is updated
keymap.set("n", "<esc>", function()
  vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
  vim.cmd("noh")
  LazyVim.cmp.actions.snippet_stop()
  return "<esc>"
end, { expr = true, desc = "Escape, clear hlsearch and multicursors" })
