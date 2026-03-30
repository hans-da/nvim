return {
  "williamboman/mason.nvim",
  cmd = "Mason",
  keys = { { "<leader>cm", "<cmd>Mason<cr>", desc = "Mason" } },
  opts = {
    ensure_installed = {
      "tsgo",
      "ts_ls",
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
    vim.defer_fn(function()
      require("mason-registry").refresh(function()
        for _, tool in ipairs(opts.ensure_installed) do
          local ok, p = pcall(require("mason-registry").get_package, tool)
          if ok and p and not p:is_installed() then
            p:install()
          end
        end
      end)
    end, 1000)
  end,
}
