return {
  "folke/lsp-trouble.nvim",
  cmd = "Trouble",
  keys = {
    { "<leader>xx", "<cmd>TroubleToggle<cr>", desc = "Trouble (Toggle)" },
    { "<leader>xw", "<cmd>TroubleToggle workspace_diagnostics<cr>", desc = "Workspace Diagnostics" },
    { "<leader>xd", "<cmd>TroubleToggle document_diagnostics<cr>", desc = "Document Diagnostics" },
    { "<leader>xq", "<cmd>TroubleToggle quickfix<cr>", desc = "Quick Fix" },
    { "<leader>xl", "<cmd>TroubleToggle loclist<cr>", desc = "Location List" },
    { "gR", "<cmd>TroubleToggle lsp_references<cr>", desc = "LSP References" },
  },
  opts = {
    use_diagnostic_signs = true,
  },
}
