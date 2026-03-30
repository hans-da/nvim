return {
  "echasnovski/mini.nvim",
  config = function()
    require("mini.ai").setup()
    require("mini.surround").setup()
    require("mini.pairs").setup({
      mappings = {
        ["<CR>"] = nil,
      },
    })
    require("mini.move").setup()
    require("mini.bufremove").setup()
    require("mini.jump2d").setup()
    require("mini.trailspace").setup()
  end,
}
