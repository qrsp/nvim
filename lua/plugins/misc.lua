return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
  },
  {
    'sQVe/sort.nvim',
    cmd = "Sort",
    opts = {
      mappings = {
        operator = false,
        textobject = false,
        motion = false,
      },
    },
  },
  {
    'kristijanhusak/vim-dadbod-ui',
    dependencies = {
      { 'tpope/vim-dadbod',                     lazy = true },
      { 'kristijanhusak/vim-dadbod-completion', ft = { 'sql', 'mysql', 'plsql' }, lazy = true },
    },
    cmd = {
      'DBUI',
      'DBUIToggle',
      'DBUIAddConnection',
      'DBUIFindBuffer',
    },
    init = function()
      vim.g.db_ui_use_nerd_fonts = 1
    end,
  },
  {
    "MagicDuck/grug-far.nvim",
    cmd = "GrugFar",
    config = function()
      require("grug-far").setup({
        normalModeSearch = true,
        transient = true,
        prefills = {
          paths = vim.fn.expand("%"),
          flags = "--ignore-case",
        },
      })
    end,
  },
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {},
    keys = {
      {
        "s",
        mode = { "n", "x", "o" },
        function()
          local input_method = vim.g.input_method
          local flash = require("flash")
          if input_method.is_enabled() then
            input_method.insert_mode()
            flash.jump({})
            input_method.normal_mode()
          else
            flash.jump({})
          end
        end,
        desc = "Flash"
      },

      { "S",     mode = { "n", "o" },      function() require("flash").treesitter() end,        desc = "Flash Treesitter" },
      { "r",     mode = "o",               function() require("flash").remote() end,            desc = "Remote Flash" },
      { "R",     mode = { "o", "x" },      function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
      { "<c-s>", mode = { "c" },           function() require("flash").toggle() end,            desc = "Toggle Flash Search" },
    },
  },
  { "nvim-tree/nvim-web-devicons",   event = "VeryLazy", },
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },
  {
    "kylechui/nvim-surround",
    version = "*",
    event = "VeryLazy",
  },
  -- Disable highlight automatic
  { "romainl/vim-cool", event = "VeryLazy", },
  {
    "folke/zen-mode.nvim",
    keys = {
      { "<F1>", "<Cmd>ZenMode<CR>" },
    },
    opts = {
      window = {
        backdrop = 0.75,
        width = 100
      }
    },
  },
}
