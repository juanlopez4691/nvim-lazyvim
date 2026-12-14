local keymap = vim.keymap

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
