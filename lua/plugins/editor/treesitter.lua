return {
  "nvim-treesitter/nvim-treesitter",
  branch = "master",
  build = ":TSUpdate",
  lazy = false,
  dependencies = {
    "nvim-treesitter/nvim-treesitter-textobjects",
    "nvim-treesitter/nvim-treesitter-context",
  },
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = {
        "bash", "c", "diff", "html", "javascript", "jsdoc", "json", "jsonc",
        "lua", "luadoc", "luap", "markdown", "markdown_inline", "python",
        "query", "regex", "toml", "tsx", "typescript", "vim", "vimdoc",
        "yaml", "java", "kotlin", "svelte", "css", "scss",
        "angular", "go", "gomod", "gowork", "gosum", "rust",
        "dockerfile", "sql", "terraform", "hcl",
      },
      highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
      },
      indent = { enable = true },
    })

    -- Forzar el inicio de Treesitter en Neovim 0.11
    vim.api.nvim_create_autocmd({ "FileType" }, {
      callback = function()
        local bufnr = vim.api.nvim_get_current_buf()
        local lang = vim.treesitter.language.get_lang(vim.bo.filetype)
        if lang then
          pcall(vim.treesitter.start, bufnr, lang)
        end
      end,
    })
  end,
}
