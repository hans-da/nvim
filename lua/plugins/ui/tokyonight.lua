return {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    style = "moon", -- Tema oscuro
    light_style = "day", -- Tema claro al detectar OS en modo luz
    transparent = false,
    terminal_colors = true,
    styles = {
      comments = { italic = true },
      keywords = { italic = true },
      functions = {},
      variables = {},
      sidebars = "dark",
      floats = "dark",
    },
    sidebars = { "qf", "help" },
    day_brightness = 0.3,
    hide_inactive_statusline = false,
    dim_inactive = false,
    lualine_bold = false,
    on_colors = function(colors)
      colors.bg = "#16161f" -- Gris azulado muy oscuro, más claro que el anterior pero sigue siendo negro profundo
      colors.bg_dark = "#101014" -- Paneles laterales
      colors.bg_float = "#101014" -- Ventanas flotantes
    end,
    on_highlights = function(highlights, colors)
      highlights["@module"] = { fg = colors.fg } -- Resalta los módulos como texto normal/variable
      highlights["@module.builtin"] = { fg = colors.red } -- Opcional: Módulos built-in en otro color
    end,
  },
  config = function(_, opts)
    require("tokyonight").setup(opts)
    vim.cmd.colorscheme("tokyonight")
  end,
}
