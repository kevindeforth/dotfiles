vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
vim.keymap.set("n", "<leader>P", '"+p', { noremap = true, silent = true })
vim.keymap.set("v", "<leader>Y", '"+y', { noremap = true, silent = true })
