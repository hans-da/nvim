return {
  "williamboman/mason.nvim",
  cmd = "Mason",
  keys = { { "<leader>cm", "<cmd>Mason<cr>", desc = "Mason" } },
  opts = {
    ensure_installed = {
      "tsgo",
      "html",
      "cssls",
      "angularls",
      "emmet_ls",
      "lua_ls",
      "pyright",
      "jsonls",
      "yamlls",
      "clangd",
      "jdtls",
      "kotlin-language-server",
      "elixir-ls",
      "next-ls",
      "gopls",
      "goimports",
      "gofumpt",
    },
    ui = {
      border = "rounded",
      icons = {
        package_installed = "✓",
        package_pending = "➜",
        package_uninstalled = "✗",
      },
    },
  },
  config = function(_, opts)
    require("mason").setup(opts)
  end,
}
