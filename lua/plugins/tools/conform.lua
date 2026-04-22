return {
  "stevearc/conform.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    formatters_by_ft = {
      javascript = { "prettier" },
      typescript = { "prettier" },
      javascriptreact = { "prettier" },
      typescriptreact = { "prettier" },
      svelte = { "prettier" },
      css = { "prettier" },
      html = { "prettier" },
      json = { "prettier" },
      markdown = { "prettier" },
      ["markdown.mdx"] = { "prettier" },
      lua = { "stylua" },
      python = { "black" },
      java = { "google-java-format" },
      kotlin = { "ktlint" },
      go = { "goimports", "gofumpt" },
      rust = { "rustfmt" },
      sh = { "shfmt" },
      bash = { "shfmt" },
      sql = { "sqlfluff" },
      terraform = { "terraform_fmt" },
      tf = { "terraform_fmt" },
      hcl = { "terraform_fmt" },
    },
    format_on_save = {
      timeout_ms = 500,
      lsp_fallback = true,
    },
  },
  init = function()
    vim.o.formatexpr = "v:lua.require('conform').formatexpr()"
  end,
  config = function(_, opts)
    require("conform").setup(opts)
    vim.keymap.set({ "n", "v" }, "<leader>mp", function()
      require("conform").format({ async = true, lsp_fallback = true })
    end, { desc = "Format with Conform" })
  end,
}
