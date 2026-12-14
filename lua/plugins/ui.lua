return {
  {
    "folke/snacks.nvim",
    opts = function(_, opts)
      local emojis = require("util.emojis")
      math.randomseed(os.time())
      local emoji = emojis[math.random(#emojis)]

      opts.dashboard = opts.dashboard or {}
      opts.dashboard.preset = opts.dashboard.preset or {}
      opts.dashboard.preset.header = table.concat({ emoji, emoji, emoji }, " ")
    end,
  },
  {
    "folke/noice.nvim",
    opts = {
      views = {
        cmdline_popup = {
          win_options = {
            wrap = true,
          },
        },
        hover = {
          win_options = {
            wrap = true,
          },
        },
      },
    },
  },
}
