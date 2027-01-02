return {
  {
    "saghen/blink.cmp",
    version = "1.*",
    dependencies = { "rafamadriz/friendly-snippets" },
    opts = {
      keymap = {
        ["<CR>"] = { "select_and_accept", "fallback" },
      },
      sources = {
        per_filetype = {
          sql = { 'snippets', 'dadbod', 'buffer' },
        },
        providers = {
          dadbod = { module = "vim_dadbod_completion.blink" },
        },
      },
      cmdline = {
        keymap = {
          preset = 'inherit',
          ['<CR>'] = { 'select_accept_and_enter', 'fallback' },
        },
        completion = { menu = { auto_show = true } },
      },
    },
  },
}
