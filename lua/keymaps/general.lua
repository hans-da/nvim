vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", { silent = true })
vim.keymap.set({ "n", "v" }, "Q", "<Nop>", { silent = true })
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

vim.keymap.set("n", "<leader>u", "<cmd>UndotreeToggle<CR>", { desc = "Undo Tree" })

vim.keymap.set("n", "<leader>nt", "<cmd>Neotree toggle<CR>", { desc = "Neotree" })
vim.keymap.set("n", "<leader>nf", "<cmd>Neotree reveal<CR>", { desc = "Neotree Reveal" })

vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Close Buffer" })
vim.keymap.set("n", "<leader>bn", "<cmd>bnext<CR>", { desc = "Next Buffer" })
vim.keymap.set("n", "<leader>bp", "<cmd>bprevious<CR>", { desc = "Prev Buffer" })

vim.keymap.set("n", "<leader>w", "<cmd>w<CR>", { desc = "Write" })
vim.keymap.set("n", "<leader>q", "<cmd>quit<CR>", { desc = "Quit" })
vim.keymap.set("n", "<leader>Q", "<cmd>qa<CR>", { desc = "Quit All" })

vim.keymap.set("n", "<C-h>", "<cmd>tmux navigate left<CR>", { desc = "Tmux Left" })
vim.keymap.set("n", "<C-j>", "<cmd>tmux navigate down<CR>", { desc = "Tmux Down" })
vim.keymap.set("n", "<C-k>", "<cmd>tmux navigate up<CR>", { desc = "Tmux Up" })
vim.keymap.set("n", "<C-l>", "<cmd>tmux navigate right<CR>", { desc = "Tmux Right" })

vim.keymap.set("n", "<A-j>", "<cmd>m .+1<CR>==", { desc = "Move Line Down" })
vim.keymap.set("n", "<A-k>", "<cmd>m .-2<CR>==", { desc = "Move Line Up" })
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move Selection Down" })
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move Selection Up" })

vim.keymap.set("n", "<leader>ee", "oif err != nil {<CR>}<Esc>O", { desc = "Error Check (Go Style)" })

vim.keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, desc = "Move Down" })
vim.keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, desc = "Move Up" })

vim.keymap.set("n", "H", "^", { desc = "Start of Line" })
vim.keymap.set("n", "L", "$", { desc = "End of Line" })
vim.keymap.set("v", "H", "^", { desc = "Start of Line" })
vim.keymap.set("v", "L", "$", { desc = "End of Line" })

vim.keymap.set("n", "<C-/>", "gcc", { remap = true, desc = "Comment Line" })
vim.keymap.set("v", "<C-/>", "gc", { remap = true, desc = "Comment Selection" })

vim.keymap.set("n", "<leader>mk", "o```<CR>```<Esc>ki", { desc = "Markdown Code Block" })
vim.keymap.set("n", "<leader>mK", "O```<CR>```<Esc>ki", { desc = "Markdown Code Block Above" })
