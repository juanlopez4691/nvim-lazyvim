local keymap = vim.keymap
local wk = require("which-key")

-- Add semi-colon at the end of the line in insert and normal modes
keymap.set({ "n", "i" }, ";;", function()
  local line = vim.api.nvim_get_current_line()
  if line:sub(-1) ~= ";" then
    local keys = vim.api.nvim_replace_termcodes("<esc>A;", true, false, true)
    vim.api.nvim_feedkeys(keys, "n", false)
  end
end, {
  noremap = true,
  silent = true,
  desc = "Append semicolon and switch to insert mode",
})

-- Select all
keymap.set({ "n", "x" }, "<C-a>", "ggVG", { noremap = true, silent = true, desc = "Select all" })

-- Increments/decrement numbers
keymap.set("n", "+", "<C-a>", { noremap = true, silent = true, desc = "Increment numbers" })
keymap.set("n", "-", "<C-x>", { noremap = true, silent = true, desc = "Decrement numbers" })
keymap.set("x", "+", "<C-a>gv", { noremap = true, silent = true, desc = "Increment numbers" })
keymap.set("x", "-", "<C-x>gv", { noremap = true, silent = true, desc = "Decrement numbers" })

wk.add({
  -- Replace selected text
  { mode = "x", "<leader>r", [["_c]], desc = "Replace selection", icon = { icon = "" } },
})
