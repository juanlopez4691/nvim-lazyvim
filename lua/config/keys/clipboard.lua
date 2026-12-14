local keymap = vim.keymap
local wk = require("which-key")

-- Paste from clipboard in insert mode
keymap.set("i", "<C-p>", "<C-r>+", { noremap = true, silent = true, desc = "Paste from clipboard in insert mode" })

wk.add({
  { mode = "n", "<leader>y", '"+y', desc = "Yank to clipboard" },
  { mode = "x", "<leader>y", '"+y', desc = "Yank selection to clipboard" },
  { mode = "n", "<leader>Y", '"+y$', desc = "Yank to end of line to clipboard" },
  { mode = { "n", "x" }, "<leader>p", '"+p', desc = "Paste from clipboard" },
  { mode = "n", "<leader>P", '"+P', desc = "Paste before from clipboard" },
  { mode = "x", "<leader>P", '"_d"+P', desc = "Paste from clipboard keeping register" },
})
