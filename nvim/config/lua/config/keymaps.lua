-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- hodbn: My old bindings
vim.keymap.set({ "n" }, "<C-l>", ":noh<CR>", { noremap = true, silent = true })

-- hodbn:
vim.keymap.set({ "i" }, "kj", "<Esc>", { noremap = true })
