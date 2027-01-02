vim.keymap.set({ "n" }, "<Leader>w", "<Cmd>write<CR>")
vim.keymap.set({ "n" }, "<Leader>q", "<Cmd>quit<CR>")
vim.keymap.set({ "n" }, "<Leader>x", "<Cmd>xa<CR>")

vim.keymap.set({ "n" }, "<Leader>dd", "<Cmd>bdelete<CR>")
vim.keymap.set({ "n" }, "<Leader>zz", "<Cmd>xa!<CR>")
vim.keymap.set({ "n" }, "<Leader>zq", "<Cmd>qa!<CR>")

--- edit
vim.keymap.set({ "i" }, "jk", "<Esc>")
vim.keymap.set({ "i" }, "kj", "<Esc>")
vim.keymap.set({ "i" }, "<A-o>", "<C-o>o")
vim.keymap.set({ "i" }, "<A-O>", "<C-o>O")
-- Avoid inputting unintended characters on Windows by using glazeWM
vim.keymap.set({ "i" }, "<F20>", "<NOP>")

vim.keymap.set({ "v" }, "I", function()
  if vim.api.nvim_get_mode().mode == "V" then
    return "<C-v>^o^I"
  else
    return "I"
  end
end, { expr = true })
vim.keymap.set({ "v" }, "A", function()
  if vim.api.nvim_get_mode().mode == "V" then
    return "<C-v>0o$A"
  else
    return "A"
  end
end, { expr = true })

--- motion
vim.keymap.set({ "n" }, "<up>", "<c-u>")
vim.keymap.set({ "n" }, "<down>", "<c-d>")

--- windows
---- jump between windows
vim.keymap.set({ "n" }, "<A-h>", "<C-w>h")
vim.keymap.set({ "n" }, "<A-j>", "<C-w>j")
vim.keymap.set({ "n" }, "<A-k>", "<C-w>k")
vim.keymap.set({ "n" }, "<A-l>", "<C-w>l")
vim.keymap.set({ "i", "t" }, "<A-h>", "<C-\\><C-N><C-w>h")
vim.keymap.set({ "i", "t" }, "<A-j>", "<C-\\><C-N><C-w>j")
vim.keymap.set({ "i", "t" }, "<A-k>", "<C-\\><C-N><C-w>k")
vim.keymap.set({ "i", "t" }, "<A-l>", "<C-\\><C-N><C-w>l")

--- terminal
vim.keymap.set({ "t" }, "<Esc>", "<C-\\><C-n>")

---- move window to new tab
vim.keymap.set({ "n" }, "<A-t>", "<C-w>T")

vim.keymap.set("n", "<leader>dx", function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { silent = true, desc = "Toggle vim diagnostics" })
vim.keymap.set("n", "<leader>dl", vim.diagnostic.setloclist)
