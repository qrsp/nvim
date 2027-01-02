local indent_group = vim.api.nvim_create_augroup("Indent", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  callback = function(ev)
    vim.bo[ev.buf].shiftwidth = 2
    vim.bo[ev.buf].tabstop = 2
  end,
  group = indent_group,
  pattern = "lua",
})

local ignored = { gitcommit = true, gitrebase = true, hgcommit = true, svn = true, xxd = true }
vim.api.nvim_create_autocmd("BufReadPost", {
  group = vim.api.nvim_create_augroup("RestoreCursor", {}),
  callback = function(ev)
    local buf = ev.buf
    if vim.b[buf].cursor_restored or vim.bo[buf].buftype ~= "" or ignored[vim.bo[buf].filetype] then
      return
    end
    vim.b[buf].cursor_restored = true
    local mark = vim.api.nvim_buf_get_mark(buf, '"')
    if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(buf)
      and vim.fn.line(".") == 1 and vim.fn.col(".") == 1 then
      vim.api.nvim_win_set_cursor(0, mark)
      vim.cmd("normal! zv")
    end
  end,
})
