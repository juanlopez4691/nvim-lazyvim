return {
  "nvim-treesitter/nvim-treesitter-textobjects",
  opts = function(_, opts)
    -- Free ]C/[C for nvim's multicursor jumps; ]c/[c still go to class starts
    local keys = opts.move.keys
    keys.goto_next_end["]C"] = nil
    keys.goto_previous_end["[C"] = nil
  end,
}
