local group = vim.api.nvim_create_augroup("LualineMacro", { clear = true })

local function refresh()
  require("lualine").refresh({ place = { "statusline" } })
end

-- Refresh lualine when macro recording starts/stops
vim.api.nvim_create_autocmd("RecordingEnter", { group = group, callback = refresh })
vim.api.nvim_create_autocmd("RecordingLeave", {
  group = group,
  callback = function()
    -- reg_recording() is still set while RecordingLeave runs
    vim.defer_fn(refresh, 50)
  end,
})
