vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", {}),
  callback = function(ev)
    local opts = { buffer = ev.buf }
    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
  end,
})

vim.api.nvim_create_user_command("InlayHintsToggle", function()
  local filter = { bufnr = 0 }
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(filter), filter)
end, {})

return {
  {
    "neovim/nvim-lspconfig",
    event = "VeryLazy",
    dependencies = {
      "mason.nvim",
    },
    config = function()
      vim.lsp.config('lua_ls', {
        settings = {
          Lua = {
            hint = {
              setType = false,
              paramType = true,
              paramName = "Disable",
              arrayIndex = "Disable",
            },
          },
        },
      })
      vim.lsp.config("rumdl", {
        cmd = { "rumdl", "server", "--config", vim.fn.stdpath("config") .. "/.rumdl.toml" },
      })

      local servers = { "ty", "ruff", "lua_ls", "rumdl" }
      for _, server in ipairs({ "intelephense", "psalm" }) do
        if vim.fn.executable(server) == 1 then
          table.insert(servers, server)
        end
      end
      vim.lsp.enable(servers)
    end,
  },
  {
    "folke/lazydev.nvim",
    ft = "lua",
    cmd = "LazyDev",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },
  {
    "mason-org/mason.nvim",
    cmd = "Mason",
    opts = {},
  },
  {
    "hedyhli/outline.nvim",
    keys = {
      { "<F3>", "<Cmd>Outline<CR>", desc = "Toggle Outline" },
    },
    opts = {
      outline_items = {
        show_symbol_lineno = true,
        show_symbol_details = false,
      },
      outline_window = {
        hide_cursor = true,
      },
    },
  },
  {
    "rachartier/tiny-inline-diagnostic.nvim",
    event = "VeryLazy",
    priority = 1000,
    opts = {},
  },
  {
    "folke/trouble.nvim",
    cmd = { "Trouble" },
    opts = { use_diagnostic_signs = true },
  },
}
