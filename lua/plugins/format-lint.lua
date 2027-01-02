local function has_python()
  return vim.fn.executable("python3") == 1 or vim.fn.executable("python") == 1
end

local function has_npm()
  return vim.fn.executable("node") == 1 and vim.fn.executable("npm") == 1
end

return {
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason.nvim" },
    opts = {
      ensure_installed = {
        "lua-language-server",
        { "ty", condition = has_python },
        "ruff",
        "rumdl",
        "stylua",
        { "sqlfluff", condition = has_python },
        { "debugpy", condition = has_python },
        { "prettierd", condition = has_npm },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    cmd = { "Format", "ConformInfo" },
    dependencies = { "mason.nvim" },
    config = function()
      require("conform").setup({
        default_format_opts = {
          timeout_ms = 5000,
          lsp_format = "fallback",
        },
        formatters = {
          sqlfluff = { options = { dialect = "ansi" } },
        },
        formatters_by_ft = {
          lua = { "stylua" },
          sql = { "sqlfluff" },
          javascript = { "prettierd" },
          json = { "prettierd" },
          jsonc = { "prettierd" },
          html = { "prettierd" },
          ["_"] = { "trim_whitespace", lsp_format = "prefer" },
        },
      })
      vim.api.nvim_create_user_command("Format", function()
        require("conform").format()
      end, {})
    end,
  },
  {
    "mfussenegger/nvim-lint",
    ft = "sql",
    dependencies = {
      "mason.nvim",
    },
    config = function()
      local lint = require("lint")
      lint.linters_by_ft = { sql = { "sqlfluff" } }
      lint.linters.sqlfluff.args = {
        "lint",
        "--format=json",
        "--dialect=ansi",
        "-",
      }
      local function lint_sql(ev)
        if vim.bo[ev.buf].filetype == "sql" then
          vim.api.nvim_buf_call(ev.buf, function()
            lint.try_lint()
          end)
        end
      end

      vim.api.nvim_create_autocmd("FileType", { pattern = "sql", callback = lint_sql })
      vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, { callback = lint_sql })
    end,
  },
}
