local function watch_run_toggle()
  if pcall(vim.api.nvim_del_augroup_by_name, "WatchRunToggle") then
    vim.notify("Stopped running Python on save")
    return
  end

  vim.api.nvim_create_autocmd("BufWritePost", {
    group = vim.api.nvim_create_augroup("WatchRunToggle", {}),
    pattern = "*.py",
    callback = function(ev)
      require("toggleterm").exec("uv run " .. vim.fn.shellescape(vim.api.nvim_buf_get_name(ev.buf)))
    end,
  })
  vim.notify("Running Python on save")
end

vim.api.nvim_create_user_command("WatchRunToggle", watch_run_toggle, {})
