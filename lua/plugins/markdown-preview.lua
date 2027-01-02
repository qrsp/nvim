return {
  {
    'MeanderingProgrammer/render-markdown.nvim',
    event = "VeryLazy",
    dependencies = {
      'nvim-treesitter/nvim-treesitter', -- Mandatory
      'nvim-tree/nvim-web-devicons',     -- Optional but recommended
    },
  },
  {
    "ywsrock/nvim-md-preview",
    build = ":MdPreviewInstall",
  },
}
