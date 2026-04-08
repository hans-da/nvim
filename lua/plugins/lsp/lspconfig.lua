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
      elixirls = {
        settings = {
          elixirLS = {
            dialyzerEnabled = true,
            fetchDeps = false,
          },
        },
      },
      nextls = {
        settings = {
          nextls = {
            credo = { enabled = true },
          },
        },
      },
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
    },
  },
  config = function(_, opts)
    vim.diagnostic.config(opts.diagnostics)
    vim.lsp.inlay_hint.enable(opts.inlay_hints.enabled)

    -- Muestra el mensaje de error completo en una ventana flotante
    vim.api.nvim_create_autocmd("CursorHold", {
      callback = function()
        vim.diagnostic.open_float(nil, {
          focusable = false,
          close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
          border = "rounded",
          source = "always",
          prefix = " ",
          scope = "cursor",
        })
      end,
    })

    -- Atajo para ver diagnóstico manualmente
    vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })

    local capabilities = vim.deepcopy(require("cmp_nvim_lsp").default_capabilities())

    local function setup_server(server, server_opts)
      local config = vim.tbl_deep_extend("force", {
        capabilities = capabilities,
      }, server_opts)
      vim.lsp.config[server] = config
    end

    require("mason-lspconfig").setup({
      ensure_installed = vim.tbl_keys(opts.servers),
      automatic_installation = true,
    })

    local ml = require("mason-lspconfig")
    local all_ms = ml.get_installed_servers()
    for _, server in ipairs(all_ms) do
      local server_opts = opts.servers[server] or {}
      setup_server(server, server_opts)
    end
    for server, server_opts in pairs(opts.servers) do
      if not vim.tbl_contains(all_ms, server) then
        setup_server(server, server_opts)
      end
    end

    vim.lsp.enable(vim.tbl_keys(opts.servers))
  end,
}
