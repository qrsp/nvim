-- -- --
-- UI --
-- -- --
vim.o.cursorline = true
vim.o.sidescrolloff = 5
vim.o.scrolloff = 8
vim.o.number = true
vim.o.relativenumber = true
vim.o.undofile = true
vim.o.termguicolors = true
vim.o.foldlevel = 10
vim.o.winborder = 'rounded'

vim.o.list = true
vim.o.listchars = "tab:»·,nbsp:+,trail:·,extends:→,precedes:←"

--- wrap indent
vim.o.breakindent = true
vim.o.showbreak = "↳"

--- search patterns
vim.o.ignorecase = true
vim.o.smartcase = true

--- edit
vim.o.inccommand = "split"    -- Preview substitute
vim.o.whichwrap = "h,l,<,>,~" -- Allow move to the previous/next line
vim.o.fileencodings = "utf-8,cp950,utf-16le,iso-2022-jp,euc-jp,sjis"

vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.shiftround = true
vim.o.tabstop = 4

--- motion
vim.o.jumpoptions = "stack"

--- function
vim.o.mouse = "a"
vim.o.clipboard = "unnamed,unnamedplus" -- To ALWAYS use the clipboard for ALL operations

--- Provider
if jit.os == "Windows" then
  vim.g.python3_host_prog = "~/venvs/neovim/Scripts/python.exe"
end
