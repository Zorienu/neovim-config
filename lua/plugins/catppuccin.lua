return {
  "catppuccin/nvim",
  name = "catppuccin",
  opts = {
    flavor = "mocha",
    custom_highlights = function ()
      return {
        SnacksDashboardHeader = { fg = "#bec8d1", bold = true },
      }
    end
  },
}
