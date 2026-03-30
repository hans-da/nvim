return {
  "numToStr/Comment.nvim",
  event = { "BufReadPost", "BufNewFile" },
  opts = {},
  config = function(_, opts)
    local comment = require("Comment")
    comment.setup(opts)
    vim.keymap.set("n", "<leader>/", function()
      local vac = require("Comment.api")
      local ESC = vim.api.nvim_replace_termcodes("<ESC>", true, false, true)
      vim.api.nvim_feedkeys(ESC, "nx", false)
      vac.toggle.linewise.current()
    end, { desc = "Comment Line" })
    vim.keymap.set("v", "<leader>/", function()
      local vac = require("Comment.api")
      local ESC = vim.api.nvim_replace_termcodes("<ESC>", true, false, true)
      vim.api.nvim_feedkeys(ESC, "nx", false)
      vac.toggle.blockwise.current()
    end, { desc = "Comment Selection" })
  end,
}
