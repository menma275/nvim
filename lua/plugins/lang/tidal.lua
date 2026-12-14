return {
  {
    "tidalcycles/vim-tidal",
    ft = "tidal",
    init = function()
      vim.g.tidal_target = "terminal"
      vim.treesitter.language.register("haskell", "tidal")
    end,
  },
}
