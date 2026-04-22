return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "hrsh7th/cmp-nvim-lsp",
  },
  opts = {
    diagnostics = {
      underline = true,
      update_in_insert = false,
      virtual_text = {
        spacing = 4,
        source = "if_many",
        prefix = "●",
      },
      severity_sort = true,
      signs = {
        text = {
          [vim.diagnostic.severity.ERROR] = " ",
          [vim.diagnostic.severity.WARN] = " ",
          [vim.diagnostic.severity.HINT] = " ",
          [vim.diagnostic.severity.INFO] = " ",
        },
      },
    },
    inlay_hints = { enabled = true },
    servers = {
      tsgo = {
        keys = {
          { "<leader>co", "<cmd>TypescriptOrganizeImports<CR>", desc = "Organize Imports" },
          { "<leader>cR", "<cmd>TypescriptRenameFile<CR>", desc = "Rename File" },
        },
        settings = {
          typescript = {
            format = {
              indentSize = vim.o.shiftwidth,
              convertTabsToSpaces = vim.o.expandtab,
              tabSize = vim.o.tabstop,
            },
          },
          javascript = {
            format = {
              indentSize = vim.o.shiftwidth,
              convertTabsToSpaces = vim.o.expandtab,
              tabSize = vim.o.tabstop,
            },
          },
          completions = {
            completeFunctionCalls = true,
          },
        },
      },
      html = {
        settings = {
          html = {
            format = {
              template = true,
            },
          },
        },
      },
      cssls = {},
      angularls = {},
      emmet_ls = {
        filetypes = { "html", "typescriptreact", "javascriptreact", "css", "sass", "scss", "less", "svelte" },
      },
      lua_ls = {
        settings = {
          Lua = {
            workspace = { checkThirdParty = false },
            completion = {
              callSnippet = "Replace",
            },
          },
        },
      },
      pyright = {},
      clangd = {},
      jsonls = {},
      yamlls = {},
      jdtls = {
        cmd = {
          "jdtls",
          "--jvm-arg=-javaagent:/home/hrlm/.local/share/nvim/mason/packages/jdtls/lombok.jar",
        },
      },
      kotlin_language_server = {},
      gopls = {
        settings = {
          gopls = {
            gofumpt = true,
            codelenses = {
              gc_details = false,
              generate = true,
              regenerate_cgo = true,
              run_govulncheck = true,
              test = true,
              tidy = true,
              upgrade_dependency = true,
              vendor = true,
            },
            hints = {
              assignVariableTypes = true,
              compositeLiteralFields = true,
              compositeLiteralTypes = true,
              constantValues = true,
              functionTypeParameters = true,
              parameterNames = true,
              rangeVariableTypes = true,
            },
            analyses = {
              nilness = true,
              unusedparams = true,
              unusedwrite = true,
              useany = true,
            },
            usePlaceholders = true,
            completeUnimported = true,
            staticcheck = true,
            directoryFilters = { "-.git", "-.vscode", "-.idea", "-.vscode-test", "-node_modules" },
            semanticTokens = true,
          },
        },
      },
      rust_analyzer = {
        settings = {
          ["rust-analyzer"] = {
            checkOnSave = {
              command = "clippy",
            },
            cargo = {
              allFeatures = true,
            },
          },
        },
      },
      tailwindcss = {},
      dockerls = {},
      docker_compose_language_service = {},
      sqlls = {},
      bashls = {},
      terraformls = {},
    },
  },
  config = function(_, opts)
    vim.diagnostic.config(opts.diagnostics)
    vim.lsp.inlay_hint.enable(opts.inlay_hints.enabled)

    -- Atajo para ver diagnóstico manualmente
    vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })

    local capabilities = vim.deepcopy(require("cmp_nvim_lsp").default_capabilities())

    require("mason-lspconfig").setup({
      ensure_installed = vim.tbl_keys(opts.servers),
      automatic_installation = true,
      handlers = {
        function(server_name)
          local server_opts = vim.tbl_deep_extend("force", {
            capabilities = vim.deepcopy(capabilities),
          }, opts.servers[server_name] or {})
          
          -- Configuracion con nvim-lspconfig
          require("lspconfig")[server_name].setup(server_opts)
        end,
      },
    })
  end,
}
