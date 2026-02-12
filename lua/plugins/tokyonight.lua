return {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    style = "night",
    on_highlights = function(hl, c)
      hl.SnacksDashboardHeader = { fg = "#bec8d1", bold = true }
      hl.FloatBorder = { fg = "#bbbbbb", bold = true }
    end,
  },
}
