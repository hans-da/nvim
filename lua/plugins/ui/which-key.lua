return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    icons = { breadcrumb = "»", separator = "→", group = "+" },
    win = { border = "rounded", padding = { 1, 2, 1, 2 } },
    layout = { height = { min = 4, max = 25 }, width = { min = 20, max = 50 }, spacing = 3 },
    show_help = true,
  },
}
