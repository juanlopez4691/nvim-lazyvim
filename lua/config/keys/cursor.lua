local keymap = vim.keymap

-- Fixes issues with Snacks smooth scroll and centering on screen
-- See https://github.com/folke/snacks.nvim/discussions/1030#discussioncomment-12109404
local scroll_timers = {} -- per window, so each one gets its own scrolloff back
local smoothScroll = function(keys)
  local win = vim.api.nvim_get_current_win()
  if scroll_timers[win] then
    scroll_timers[win]:close()
  end
  vim.wo[win].scrolloff = 999
  scroll_timers[win] = vim.defer_fn(function()
    scroll_timers[win] = nil
    if vim.api.nvim_win_is_valid(win) then
      vim.wo[win].scrolloff = 8
    end
  end, 500)
  return keys
end

vim.keymap.set("n", "<C-d>", function()
  return smoothScroll("<C-d>")
end, { expr = true, desc = "Scroll half page down" })

vim.keymap.set("n", "<C-u>", function()
  return smoothScroll("<C-u>")
end, { expr = true, desc = "Scroll half page up" })

keymap.set("n", "G", "Gzz", { desc = "Scroll to end" })

-- LazyVim's n/N (fixed direction, open folds) plus centering
keymap.set("n", "n", "'Nn'[v:searchforward].'zvzz'", { expr = true, desc = "Next occurrence" })
keymap.set("n", "N", "'nN'[v:searchforward].'zvzz'", { expr = true, desc = "Previous occurrence" })
