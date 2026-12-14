return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- flutter-tools.nvim manages dartls automatically
        dartls = { enabled = false },
      },
    },
  },
  {
    "nvim-flutter/flutter-tools.nvim",
    lazy = false,
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    opts = {},
  },
}
