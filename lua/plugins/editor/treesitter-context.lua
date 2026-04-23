return {
  "nvim-treesitter/nvim-treesitter-context",
  -- Solo cargar en estos lenguajes, nunca en markdown ni texto
  ft = { "lua", "python", "javascript", "typescript", "go", "rust", "c", "cpp", "java" },
  opts = {
    enable = true,
    max_lines = 3,
    trim_scope = "outer",
    patterns = {
      default = {
        "class",
        "function",
        "method",
        "for",
        "while",
        "if",
        "switch",
        "case",
      },
    },
  },
}
