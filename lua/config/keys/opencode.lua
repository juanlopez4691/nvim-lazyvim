local wk = require("which-key")

local cmd = "opencode"
local opts = { win = { position = "right" } }

-- Normal mode only: in terminal mode, typing " at" in a prompt would trigger these
wk.add({
  { "<leader>a", group = "AI (OpenCode)", icon = "󰚩 " },
  {
    mode = "n",
    "<leader>at",
    function()
      Snacks.terminal.toggle(cmd, opts)
    end,
    desc = "Toggle OpenCode",
  },
  {
    mode = "n",
    "<leader>aq",
    function()
      local win = Snacks.terminal.get(cmd, { create = false })
      if win then
        win:close()
      end
    end,
    desc = "Close OpenCode",
  },
})
