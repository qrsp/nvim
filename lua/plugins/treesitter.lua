local languages = {
  "bash",
  "html",
  "javascript",
  "json",
  "lua",
  "luap",
  "markdown",
  "markdown_inline",
  "python",
  "yaml",
  "sql",
  "powershell",
  "xml",
}
return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    init = function()
      vim.env.CC = "gcc"
    end,
    config = function()
      -- replicate `ensure_installed`, runs asynchronously, skips existing languages
      require("nvim-treesitter").install(languages)

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("TreeSitter", {}),
        callback = function(ev)
          if vim.bo[ev.buf].buftype ~= "" then
            return
          end
          local lang = vim.treesitter.language.get_lang(ev.match)
          if not lang or not vim.treesitter.language.add(lang) then
            return
          end

          -- replicate `highlight = { enable = true }`
          vim.treesitter.start(ev.buf, lang)

          -- replicate `fold = { enable = true }`
          vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
          vim.wo[0][0].foldmethod = "expr"

          -- replicate `indent = { enable = true }`
          vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-context",
    dependencies = {
      { "nvim-treesitter/nvim-treesitter" },
    },
    cmd = { "TSContext" },
    opts = {
      enable = false,
    },
  },
  {
    "windwp/nvim-ts-autotag",
    opts = {},
  },
  { "hiphish/rainbow-delimiters.nvim",
    event = "VeryLazy",
    submodules = false,
  },
}
