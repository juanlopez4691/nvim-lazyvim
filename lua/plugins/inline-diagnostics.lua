return {
  "rachartier/tiny-inline-diagnostic.nvim",
  event = "VeryLazy",
  opts = {
    preset = "powerline",
    options = {
      override_open_float = true,
      show_all_diags_on_cursorline = true,
      use_icons_from_diagnostic = true,
      add_messages = {
        messages = true,
        show_multiple_glyphs = false,
      },
      multilines = {
        enabled = true,
        trim_whitespace = true,
        always_show = true,
      },
    },
  },
}
