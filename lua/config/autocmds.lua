-- lua/config/autocmds.lua

local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

local config_group = augroup("ConfigGroup", { clear = true })

-- Forzar el inicio de Treesitter en Neovim 0.11+
autocmd("FileType", {
  group = config_group,
  callback = function()
    local bufnr = vim.api.nvim_get_current_buf()
    local lang = vim.treesitter.language.get_lang(vim.bo.filetype)
    if lang then
      pcall(vim.treesitter.start, bufnr, lang)
    end
  end,
})

-- Muestra el mensaje de error completo en una ventana flotante (CursorHold)
autocmd("CursorHold", {
  group = config_group,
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

-- LSP Keymaps on LspAttach
autocmd("LspAttach", {
  group = config_group,
  callback = function(event)
    local map = function(keys, func, desc)
      vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
    end

    map("gd", function() require("telescope.builtin").lsp_definitions() end, "Goto Definition")
    map("gD", vim.lsp.buf.declaration, "Goto Declaration")
    map("gi", function() require("telescope.builtin").lsp_implementations() end, "Goto Implementation")
    map("gr", function() require("telescope.builtin").lsp_references() end, "Goto References")
    map("gt", function() require("telescope.builtin").lsp_type_definitions() end, "Goto Type Definition")
    map("K", vim.lsp.buf.hover, "Hover Documentation")
    map("<leader>sh", vim.lsp.buf.signature_help, "Signature Help")
    
    map("[d", vim.diagnostic.goto_prev, "Previous Diagnostic")
    map("]d", vim.diagnostic.goto_next, "Next Diagnostic")
    map("[e", function() vim.diagnostic.goto_prev({ severity = vim.diagnostic.severity.ERROR }) end, "Previous Error")
    map("]e", function() vim.diagnostic.goto_next({ severity = vim.diagnostic.severity.ERROR }) end, "Next Error")
    
    map("<leader>la", vim.lsp.buf.code_action, "Code Action")
    map("<leader>rn", vim.lsp.buf.rename, "Rename")
    map("<leader>ld", vim.lsp.buf.type_definition, "Type Definition")
    map("<leader>ls", vim.lsp.buf.document_symbol, "Document Symbols")
    map("<leader>lS", vim.lsp.buf.workspace_symbol, "Workspace Symbols")
    
    map("<leader>wa", vim.lsp.buf.add_workspace_folder, "Add Workspace Folder")
    map("<leader>wr", vim.lsp.buf.remove_workspace_folder, "Remove Workspace Folder")
    map("<leader>wl", function() print(vim.inspect(vim.lsp.buf.list_workspace_folders())) end, "List Workspace Folders")
    
    -- Format Buffer with fallback to LSP
    map("<leader>lf", function()
      require("conform").format({ async = true, lsp_fallback = true })
    end, "Format Buffer")
  end,
})
