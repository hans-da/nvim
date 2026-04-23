return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  lazy = false,
  dependencies = {
    "nvim-treesitter/nvim-treesitter-textobjects",
    "nvim-treesitter/nvim-treesitter-context",
  },
  config = function()
    local ok, ts = pcall(require, "nvim-treesitter")
    if not ok then return end

    ts.setup({
      install_dir = vim.fn.stdpath("data") .. "/site",
    })

    -- Instalación asíncrona de parsers
    -- Incluimos vim, vimdoc y lua para que sus queries coincidan con los parsers del plugin
    -- Seguimos omitiendo markdown y markdown_inline para usar los nativos de Neovim 0.12
    ts.install({
      "bash", "c", "diff", "html", "javascript", "jsdoc", "json",
      "lua", "luadoc", "luap", "python", "regex", "toml", "tsx", "typescript",
      "vim", "vimdoc", "query",
      "yaml", "java", "svelte", "css", "scss",
      "angular", "go", "gomod", "gowork", "gosum", "rust",
      "dockerfile", "sql", "terraform", "hcl",
    })
  end,
}
