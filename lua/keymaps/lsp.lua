vim.keymap.set("n", "<leader>lf", function() require("lsp.format").format({ async = true }) end, { desc = "Format Buffer" })

vim.keymap.set("n", "<leader>rn", function() require("lsp.rename").rename() end, { desc = "Rename" })

vim.keymap.set("n", "gd", function() require("telescope.builtin").lsp_definitions() end, { desc = "Goto Definition" })
vim.keymap.set("n", "gD", function() require("telescope.builtin").lsp_declarations() end, { desc = "Goto Declaration" })
vim.keymap.set("n", "gi", function() require("telescope.builtin").lsp_implementations() end, { desc = "Goto Implementation" })
vim.keymap.set("n", "gr", function() require("telescope.builtin").lsp_references() end, { desc = "Goto References" })
vim.keymap.set("n", "gt", function() require("telescope.builtin").lsp_type_definitions() end, { desc = "Goto Type Definition" })

vim.keymap.set("n", "K", function() vim.lsp.buf.hover() end, { desc = "Hover Documentation" })
vim.keymap.set("n", "<leader>sh", function() vim.lsp.buf.signature_help() end, { desc = "Signature Help" })

vim.keymap.set("n", "[d", function() vim.diagnostic.goto_prev() end, { desc = "Previous Diagnostic" })
vim.keymap.set("n", "]d", function() vim.diagnostic.goto_next() end, { desc = "Next Diagnostic" })
vim.keymap.set("n", "[e", function()
  vim.diagnostic.goto_prev({ severity = vim.diagnostic.severity.ERROR })
end, { desc = "Previous Error" })
vim.keymap.set("n", "]e", function()
  vim.diagnostic.goto_next({ severity = vim.diagnostic.severity.ERROR })
end, { desc = "Next Error" })

vim.keymap.set("n", "<leader>la", function() vim.lsp.buf.code_action() end, { desc = "Code Action" })
vim.keymap.set("n", "<leader>ld", function() vim.lsp.buf.type_definition() end, { desc = "Type Definition" })
vim.keymap.set("n", "<leader>ls", function() vim.lsp.buf.document_symbol() end, { desc = "Document Symbols" })
vim.keymap.set("n", "<leader>lS", function() vim.lsp.buf.workspace_symbol() end, { desc = "Workspace Symbols" })

vim.keymap.set("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, { desc = "Add Workspace Folder" })
vim.keymap.set("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, { desc = "Remove Workspace Folder" })
vim.keymap.set("n", "<leader>wl", function() print(vim.inspect(vim.lsp.buf.list_workspace_folders())) end, { desc = "List Workspace Folders" })

vim.keymap.set("n", "<leader>am", "<cmd>lua vim.lsp.buf.add_workspace_folder()<CR>", { desc = "Add Workspace" })
vim.keymap.set("n", "<leader>rm", "<cmd>lua vim.lsp.buf.remove_workspace_folder()<CR>", { desc = "Remove Workspace" })
vim.keymap.set("n", "<leader>lm", "<cmd>lua print(vim.inspect(vim.lsp.buf.list_workspace_folders()))<CR>", { desc = "List Workspaces" })

vim.keymap.set("i", "<C-a>", "<cmd>lua require('luasnip').jump(1)<CR>", { desc = "Snip Next" })
vim.keymap.set("s", "<C-a>", "<cmd>lua require('luasnip').jump(1)<CR>", { desc = "Snip Next" })
vim.keymap.set("i", "<C-z>", "<cmd>lua require('luasnip').jump(-1)<CR>", { desc = "Snip Prev" })
vim.keymap.set("s", "<C-z>", "<cmd>lua require('luasnip').jump(-1)<CR>", { desc = "Snip Prev" })
