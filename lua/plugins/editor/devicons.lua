return {
  "nvim-tree/nvim-web-devicons",
  opts = {
    override = {},
    default = true,
  },
  config = function(_, opts)
    require("nvim-web-devicons").setup(opts)
  end,
}
