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

-- Accents and other special characters for Spanish and Catalan
keymap.set("i", "<A-e>", "<C-k>Eu", { desc = "Insert €" })
keymap.set("i", "<A-'>", "<C-k>'", { desc = "Acute accent" })
keymap.set("i", "<A-`>", "<C-k>`", { desc = "Grave accent" })
keymap.set("i", "<A-;>", "<C-k>:", { desc = "Diaeresis" })
keymap.set("i", "<A-n>", "<C-k>~n", { desc = "Insert ñ" })
keymap.set("i", "<A-N>", "<C-k>~N", { desc = "Insert Ñ" })
keymap.set("i", "<A-c>", "<C-k>,c", { desc = "Insert ç" })
keymap.set("i", "<A-C>", "<C-k>,C", { desc = "Insert Ç" })
keymap.set("i", "<A-1>", "<C-k>~!", { desc = "Insert ¡" })
keymap.set("i", "<A-/>", "<C-k>~?", { desc = "Insert ¿" })
keymap.set("i", "<A-.>", "<C-k>~.", { desc = "Insert ·" })
keymap.set("i", '<A-">', "<C-k>:", { desc = "Diaeresis" })

-- Move cursor while in insert mode (naughty boy!)
-- Should not start a new undo sequence
keymap.set("i", "<A-h>", "<C-G>U<Left>", { desc = "Move cursor left" })
keymap.set("i", "<A-l>", "<C-G>U<Right>", { desc = "Move cursor right" })

-- Redefine backspace to start a new undo sequence
keymap.set("i", "<C-H>", "<C-G>u<C-H>", { desc = "Delete previous character" })

-- Paste from clipboard in insert mode
keymap.set("i", "<C-p>", "<C-r>+", { noremap = true, silent = true, desc = "Paste from clipboard in insert mode" })

-- Select all
keymap.set({ "n", "x" }, "<C-a>", "ggVG", { noremap = true, silent = true, desc = "Select all" })

-- Increments/decrement numbers
keymap.set("n", "+", "<C-a>", { noremap = true, silent = true, desc = "Increment numbers" })
keymap.set("n", "-", "<C-x>", { noremap = true, silent = true, desc = "Decrement numbers" })
keymap.set("x", "+", "<C-a>gv", { noremap = true, silent = true, desc = "Increment numbers" })
keymap.set("x", "-", "<C-x>gv", { noremap = true, silent = true, desc = "Decrement numbers" })

wk.add({
  -- Clipboard
  { mode = "n", "<leader>y", '"+y', desc = "Yank to clipboard" },
  { mode = "x", "<leader>y", '"+y', desc = "Yank selection to clipboard" },
  { mode = "n", "<leader>Y", '"+y$', desc = "Yank to end of line to clipboard" },
  { mode = { "n", "x" }, "<leader>p", '"+p', desc = "Paste from clipboard" },
  { mode = "n", "<leader>P", '"+P', desc = "Paste before from clipboard" },
  { mode = "x", "<leader>P", '"_d"+P', desc = "Paste from clipboard keeping register" },

  -- Replace selected text
  { mode = "x", "<leader>r", [["_c]], desc = "Replace selection", icon = { icon = "" } },

  -- Replace occurrences of selected text
  {
    mode = "x",
    "<leader>sR",
    function()
      -- Yank the selected text into the 'v' register
      vim.cmd('normal! gv"vy')

      -- Get the contents of the 'v' register
      local selected_text = vim.fn.getreg("v")

      if type(selected_text) ~= "string" then
        return
      end

      -- Check if selected text is empty
      if selected_text == "" then
        vim.notify("No text selected", vim.log.levels.WARN)
        return
      end

      -- Escape special characters for Vim's search
      local escaped_text = vim.fn.escape(selected_text, "/\\")

      -- Replace newlines with a special placeholder for substitution
      escaped_text = escaped_text:gsub("\n", "\\n")

      -- Prompt for replacement text
      local replacement_text = vim.fn.input("Replace with: ")

      -- Set up the search command
      local cmd = string.format("%%s/%s/%s/gc", escaped_text, vim.fn.escape(replacement_text, "/\\"))

      -- Provide information about confirmation options
      vim.notify("Options: [y]es, [n]o, [a]ll, [q]uit, [l]ast", vim.log.levels.INFO)

      -- Execute the command safely
      local success, err = pcall(function()
        vim.cmd(cmd)
      end)

      if not success then
        vim.notify("Error executing substitution: " .. err, vim.log.levels.ERROR)
      end
    end,
    desc = "Replace occurrences of selection",
    icon = { icon = "", color = "yellow" },
  },
})
