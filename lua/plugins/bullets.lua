return {
  {
    "bullets-vim/bullets.vim",
    ft = "markdown",
    init = function()
      vim.g.bullets_enabled_file_types = { "markdown" }
      vim.g.bullets_set_mappings = 0
      vim.g.bullets_outline_levels = { "std-" }

      vim.g.bullets_custom_mappings = {
        -- Automatic bullets
        { "nnoremap", "o", "<Plug>(bullets-newline)" },
        { "inoremap", "<A-o>", "<Esc><Plug>(bullets-newline)" },

        -- Demote
        { "inoremap", "<C-t>", "<Plug>(bullets-demote)" },
        { "nnoremap", ">>", "<Plug>(bullets-demote)" },
        { "vnoremap", ">", "<Plug>(bullets-demote)" },

        -- Promote
        { "inoremap", "<C-d>", "<Plug>(bullets-promote)" },
        { "nnoremap", "<<", "<Plug>(bullets-promote)" },
        { "vnoremap", "<", "<Plug>(bullets-promote)" },
      }
    end,
  },
}
